# Firestore Architecture Reference

Load when: designing collections, modeling data, writing security rules, setting up indexes, building real-time listeners, or making any Firestore architectural decision.

---

## FIRESTORE MENTAL MODEL FOR ORBIT

Think in **read patterns**, not entity relationships. Firestore has no joins — you model data around how it will be queried, not how it logically relates. The wrong choice here is expensive to reverse.

**Before designing any collection, answer:**
1. What queries will this data serve? (List the exact `where` + `orderBy` clauses)
2. Who reads this? Who writes this?
3. How often does it change? (affects denormalization strategy)
4. Does it need real-time updates? (stream vs. one-shot)
5. What's the expected document count? (affects index strategy)

---

## COLLECTION DESIGN PATTERNS

### Top-Level vs. Subcollection

```
Top-level collection:    /users/{uid}
  Use when: queried independently, shared across parents, 
            need collection group queries

Subcollection:          /users/{uid}/connections/{connectionId}
  Use when: always accessed via parent, never queried across parents,
            logical ownership (delete parent = delete children)

Hybrid (denormalized):  Store summary in parent doc + full data in subcollection
  Use when: list view needs summary data, detail view needs full data
```

### Orbit-Specific Collection Structure
```
/users/{uid}
  - profile data, settings, orb configuration
  
/users/{uid}/connections/{targetUid}
  - connection metadata, ring assignment, last interaction
  
/spaces/{spaceId}
  - space definition, member list (if small), broadcast settings
  
/spaces/{spaceId}/members/{uid}
  - membership data, join time, role
  
/spaces/{spaceId}/broadcasts/{broadcastId}
  - broadcast messages visible to space members
  
/groups/{groupId}
  - group entity, participant list
  
/groups/{groupId}/messages/{messageId}
  - individual messages, indexed by createdAt
  
/plans/{planId}
  - plan data, participants, space scoping if applicable
```

---

## DATA MODELING RULES

### Denormalization is Correct Here
Firestore is not a relational DB. Duplication is intentional:

```dart
// User's connection document stores displayName + avatarUrl
// even though that data also lives in /users/{uid}
// Why: listing connections doesn't require N user document reads
class ConnectionModel {
  final String targetUid;
  final String displayName;   // denormalized from /users/{targetUid}
  final String? avatarUrl;    // denormalized from /users/{targetUid}
  final OrbRing ring;         // Inner / Middle / Outer
  final DateTime connectedAt;
  final DateTime? lastInteractedAt;
}
```

**Update strategy**: Use Cloud Functions or batch writes to keep denormalized fields in sync when the source changes.

### Document Size
- Max document size: **1MB** (stay well under — aim for <10KB per document)
- Large arrays (member lists, message lists) → use subcollections instead
- Rule of thumb: if a field can grow unbounded, it belongs in a subcollection

### Timestamps
Always use `FieldValue.serverTimestamp()` for writes, never `DateTime.now()`:
```dart
// Write
'createdAt': FieldValue.serverTimestamp(),

// Read — Firestore Timestamp converts to DateTime
final createdAt = (data['createdAt'] as Timestamp).toDate();
```

### IDs
- User documents: use Firebase Auth UID as document ID (`/users/{uid}`)
- All other documents: let Firestore auto-generate (`collection.doc()`)
- Never use sequential IDs — they create write hotspots

---

## REAL-TIME PATTERNS

### Stream in Repository, BLoC consumes via emit.forEach

```dart
// Repository — returns Stream
Stream<List<ConnectionEntity>> watchConnections(String uid) {
  return firestore
      .collection('users')
      .doc(uid)
      .collection('connections')
      .orderBy('lastInteractedAt', descending: true)
      .snapshots()
      .map((snap) => snap.docs.map(ConnectionModel.fromFirestore).map(_mapper.toEntity).toList());
}

// BLoC — consumes stream without .then()
Future<void> _onStarted(_Started event, Emitter<ConnectionsState> emit) async {
  emit(const ConnectionsState.loading());
  await emit.forEach(
    _repository.watchConnections(_authService.currentUid),
    onData: (connections) => ConnectionsState.success(connections),
    onError: (e, _) => ConnectionsState.failure(Failure.fromException(e)),
  );
}
```

### Presence / Online Status

```dart
// Set online on auth, offline on disconnect
final presenceRef = firestore.collection('users').doc(uid);
await presenceRef.update({'isOnline': true, 'lastSeen': FieldValue.serverTimestamp()});

// Firestore doesn't have native onDisconnect — use Firebase RTDB for presence
// or Cloud Functions triggered on auth state change
```

### Pagination

```dart
Stream<List<MessageEntity>> watchMessages(String groupId, {int limit = 30}) {
  return firestore
      .collection('groups')
      .doc(groupId)
      .collection('messages')
      .orderBy('createdAt', descending: true)
      .limit(limit)
      .snapshots()
      .map((snap) => snap.docs.map(MessageModel.fromFirestore).map(_mapper.toEntity).toList());
}

// Load more: use last document as cursor
Future<List<MessageEntity>> loadMoreMessages(
  String groupId,
  DocumentSnapshot lastDoc,
) async {
  final snap = await firestore
      .collection('groups')
      .doc(groupId)
      .collection('messages')
      .orderBy('createdAt', descending: true)
      .startAfterDocument(lastDoc)
      .limit(30)
      .get();
  return snap.docs.map(MessageModel.fromFirestore).map(_mapper.toEntity).toList();
}
```

---

## SECURITY RULES

### Structure
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Helper functions — define once, reuse everywhere
    function isAuthenticated() {
      return request.auth != null;
    }
    
    function isOwner(uid) {
      return request.auth.uid == uid;
    }
    
    function isConnected(uid) {
      return isAuthenticated() &&
        exists(/databases/$(database)/documents/users/$(request.auth.uid)/connections/$(uid));
    }
    
    function isSpaceMember(spaceId) {
      return isAuthenticated() &&
        exists(/databases/$(database)/documents/spaces/$(spaceId)/members/$(request.auth.uid));
    }
    
    // User documents
    match /users/{uid} {
      allow read: if isAuthenticated();       // any auth user can read profiles
      allow write: if isOwner(uid);           // only owner writes their own profile
      
      match /connections/{targetUid} {
        allow read: if isOwner(uid);          // only you see your connections
        allow write: if isOwner(uid);
      }
    }
    
    // Spaces
    match /spaces/{spaceId} {
      allow read: if isSpaceMember(spaceId);
      allow create: if isAuthenticated();
      allow update: if isSpaceMember(spaceId);
      allow delete: if false;                 // never delete spaces directly
      
      match /members/{uid} {
        allow read: if isSpaceMember(spaceId);
        allow write: if isOwner(uid);         // join/leave is self-service
      }
      
      match /broadcasts/{broadcastId} {
        allow read: if isSpaceMember(spaceId);
        allow create: if isSpaceMember(spaceId);
        allow update, delete: if isOwner(resource.data.authorId);
      }
    }
    
    // Groups / conversations
    match /groups/{groupId} {
      allow read, write: if isAuthenticated() &&
        request.auth.uid in resource.data.participantIds;
      
      match /messages/{messageId} {
        allow read: if isAuthenticated() &&
          request.auth.uid in get(/databases/$(database)/documents/groups/$(groupId)).data.participantIds;
        allow create: if isAuthenticated() &&
          request.auth.uid in get(/databases/$(database)/documents/groups/$(groupId)).data.participantIds;
        allow update, delete: if isOwner(resource.data.authorId);
      }
    }
  }
}
```

### Security Rules Checklist
- [ ] Every collection has explicit read AND write rules
- [ ] No collection is left with `allow read, write: if true`
- [ ] Authentication checked on every rule (`isAuthenticated()`)
- [ ] Ownership verified for mutations
- [ ] Helper functions used for repeated logic
- [ ] Cross-referenced with `firebase_collections.dart`

---

## INDEXES

Firestore auto-indexes single fields. Composite indexes needed for:
- `where` on field A + `orderBy` on field B
- `where` on multiple fields
- Collection group queries

```json
// firestore.indexes.json
{
  "indexes": [
    {
      "collectionGroup": "messages",
      "queryScope": "COLLECTION",
      "fields": [
        { "fieldPath": "groupId", "order": "ASCENDING" },
        { "fieldPath": "createdAt", "order": "DESCENDING" }
      ]
    },
    {
      "collectionGroup": "connections",
      "queryScope": "COLLECTION",
      "fields": [
        { "fieldPath": "ring", "order": "ASCENDING" },
        { "fieldPath": "lastInteractedAt", "order": "DESCENDING" }
      ]
    }
  ]
}
```

**Rule**: If a query causes a "requires an index" error in dev, add it to `firestore.indexes.json` immediately — don't rely on the auto-generated link.

---

## BATCH WRITES & TRANSACTIONS

```dart
// Batch — multiple writes, no read-before-write needed
final batch = firestore.batch();
batch.set(firestore.collection('groups').doc(groupId), groupData);
batch.set(
  firestore.collection('users').doc(uid).collection('connections').doc(targetUid),
  connectionData,
);
await batch.commit();

// Transaction — read then write atomically
await firestore.runTransaction((transaction) async {
  final doc = await transaction.get(firestore.collection('spaces').doc(spaceId));
  final currentCount = doc.data()!['memberCount'] as int;
  transaction.update(doc.reference, {'memberCount': currentCount + 1});
});
```

Use **batch** when: multiple writes that must succeed together, no read-before-write.
Use **transaction** when: write depends on current value (counters, conditional updates).

---

## OFFLINE SYNC

Firestore has built-in offline persistence — enable it at app init:

```dart
// main.dart / firebase init
await Firebase.initializeApp();
FirebaseFirestore.instance.settings = const Settings(
  persistenceEnabled: true,
  cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
);
```

**What you get for free**: reads serve from cache when offline; writes queue locally and sync when reconnected.

**What you must handle manually**:
- Show sync status (pending writes indicator)
- Conflict resolution for concurrent edits
- Stale cache detection for time-sensitive data

```dart
// Check if data came from cache
final snap = await firestore.collection('users').doc(uid).get();
final isFromCache = snap.metadata.isFromCache;
final hasPendingWrites = snap.metadata.hasPendingWrites;
```

---

## ARCHITECTURE DECISION RECORD TEMPLATE

When making a significant Firestore design decision, record it:

```markdown
## Decision: [Short title]
**Date**: YYYY-MM-DD
**Status**: Accepted

### Context
[What problem are we solving? What constraints exist?]

### Decision
[What we chose and the exact schema/structure]

### Alternatives Considered
[What else we looked at and why we rejected it]

### Consequences
[Read performance, write costs, query limitations, future flexibility]
```
