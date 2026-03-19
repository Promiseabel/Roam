# Code Documentation Reference

Load when: writing JSDoc, Python docstrings, inline comments, module-level documentation, or any documentation that lives inside source code.

---

## THE PRINCIPLE

Code documentation has one rule: **document the why, not the what.**

The code already says what it does. Comments explain decisions, constraints, gotchas, and context that the code can't express.

```javascript
// BAD — describes what the code does (readable from the code)
// Increment the counter
counter++

// BAD — obvious
// Return the user's name
return user.name

// GOOD — explains why
// Increment before reading: the downstream service expects a 1-indexed value
counter++

// GOOD — explains a non-obvious constraint
// Use createdAt over updatedAt: updatedAt changes on soft-delete, 
// which would break the sort order for active users
return users.sort((a, b) => a.createdAt - b.createdAt)
```

---

## JSDOC (JavaScript / TypeScript)

### Function Documentation
```javascript
/**
 * Sends a message to a conversation and updates the unread count.
 *
 * @param {string} conversationId - The UUID of the target conversation
 * @param {Object} message - The message payload
 * @param {string} message.content - Message body (max 4000 chars)
 * @param {'text'|'image'|'file'} [message.type='text'] - Message type
 * @param {string} [message.replyToId] - ID of message being replied to
 * @returns {Promise<Message>} The created message with server-assigned ID and timestamp
 * @throws {NotFoundError} If the conversation doesn't exist or user lacks access
 * @throws {ValidationError} If content exceeds 4000 characters
 *
 * @example
 * const message = await sendMessage('conv_abc', {
 *   content: 'Hello!',
 *   type: 'text',
 * })
 * // → { id: 'msg_xyz', content: 'Hello!', createdAt: '2025-...', ... }
 */
async function sendMessage(conversationId, message) { ... }
```

### Class Documentation
```javascript
/**
 * Manages real-time WebSocket connections for a user session.
 *
 * Maintains a pool of connections and automatically reconnects on
 * unexpected disconnection with exponential backoff.
 *
 * @example
 * const socket = new SocketManager({ userId: 'usr_abc', token: '...' })
 * socket.on('message', (msg) => console.log(msg))
 * await socket.connect()
 */
class SocketManager {
  /**
   * @param {Object} options
   * @param {string} options.userId - The authenticated user's ID
   * @param {string} options.token - A valid auth token
   * @param {number} [options.maxRetries=5] - Max reconnection attempts
   */
  constructor(options) { ... }
}
```

### TypeScript — When JSDoc Overlaps with Types
In TypeScript, don't repeat type information JSDoc can infer. Focus on semantics:

```typescript
/**
 * Calculates the expiration timestamp for a session token.
 *
 * The result is floored to the nearest second to ensure consistent
 * behavior across time zones (some edge cases in iOS Safari).
 *
 * @param issuedAt - Unix timestamp when the token was issued
 * @returns Unix timestamp when the token expires (issuedAt + TTL)
 */
function calculateExpiry(issuedAt: number): number { ... }

// ✅ Focuses on the floor-to-second behavior (not obvious from code)
// ✅ Explains the reasoning (iOS Safari edge case)
// ✅ Defines the return value semantically (not just "a number")
```

### When to Skip JSDoc
- Simple utility functions where name and types are self-documenting
- Private/internal functions in a small module
- Test helper functions

---

## PYTHON DOCSTRINGS

### Google Style (Recommended)
```python
def send_message(conversation_id: str, content: str, message_type: str = "text") -> dict:
    """Sends a message to a conversation and returns the created message.

    Updates the conversation's unread count and sends push notifications
    to offline participants.

    Args:
        conversation_id: The UUID of the target conversation.
        content: Message body. Must be between 1 and 4000 characters.
        message_type: One of "text", "image", or "file". Defaults to "text".

    Returns:
        The created message as a dict with keys: id, content, type,
        created_at, conversation_id, sender_id.

    Raises:
        NotFoundError: If conversation_id doesn't exist or the caller
            lacks access.
        ValidationError: If content is empty or exceeds 4000 characters.

    Example:
        >>> message = send_message("conv_abc", "Hello!")
        >>> print(message["id"])
        msg_xyz123
    """
```

### NumPy Style (for data science / scientific code)
```python
def moving_average(data: np.ndarray, window: int) -> np.ndarray:
    """Compute the moving average of a time series.

    Parameters
    ----------
    data : np.ndarray
        1D array of numerical values.
    window : int
        Number of periods to average over. Must be > 0 and <= len(data).

    Returns
    -------
    np.ndarray
        Array of length len(data) - window + 1 containing moving averages.

    Notes
    -----
    Uses a simple rolling mean. For weighted averages, see
    `weighted_moving_average`.
    """
```

### Module-Level Docstring
```python
"""
User authentication service.

Handles token issuance, validation, and revocation for the API.
Tokens use JWT with RS256 signing; the public key is loaded from
the SIGNING_KEY_PATH environment variable.

Typical usage:
    token = issue_token(user_id='usr_abc', scopes=['read', 'write'])
    claims = validate_token(token)  # raises if invalid/expired
"""
```

---

## INLINE COMMENTS

### Use Comments For:

**Non-obvious business logic:**
```python
# Refunds are capped at 90 days per the terms of service (§4.2)
# even if the payment processor would allow longer windows
if days_since_purchase > 90:
    raise RefundWindowExpired()
```

**Workarounds and known issues:**
```javascript
// HACK: Chrome 91-93 has a bug where ResizeObserver fires on hidden
// elements, causing a cascade. Skip if display: none.
// Remove when Chrome 94+ adoption hits 95%: crbug.com/1234567
if (getComputedStyle(el).display === 'none') return
```

**Performance decisions:**
```python
# Using a set here for O(1) lookup — the naive list.contains() 
# was the bottleneck at 10k+ items per request
seen_ids = set()
```

**Magic numbers:**
```javascript
// 86400 = seconds in a day
const SESSION_TTL = 7 * 86400
```

**Why not the obvious approach:**
```python
# Don't use datetime.utcnow() — it returns naive datetimes and 
# causes subtle bugs when comparing with timezone-aware datetimes
# from the database. Always use datetime.now(timezone.utc).
created_at = datetime.now(timezone.utc)
```

### TODO/FIXME Format
```javascript
// TODO(username): Remove this after migration to v2 API (ticket: PROJ-1234)
// FIXME: This doesn't handle the case where userId is null — #456
// HACK: Temporary workaround for vendor bug, remove after upgrade
// NOTE: This runs in a background thread — don't touch shared state
```

---

## MODULE / FILE HEADERS

For complex modules, add a header comment explaining scope and non-obvious design:

```javascript
/**
 * Orbit visualization engine.
 *
 * Renders the orbital rings and connection nodes using Canvas 2D.
 * Separate from the data layer — this module is pure presentation.
 *
 * Key concepts:
 * - OrbitalRing: a rendered circle at a specific radius
 * - ConnectionNode: a dot placed on a ring representing a person/group
 * - Pulse: animation played when a new message arrives
 *
 * Performance notes:
 * - All positions are cached after the first render pass
 * - Animations use requestAnimationFrame, not CSS transitions
 * - Canvas is redrawn only on data change or resize (not every frame)
 */
```

---

## WHAT NOT TO DOCUMENT

```python
# BAD: States the obvious
x = x + 1  # Add 1 to x

# BAD: Mirrors variable name
user_count = 0  # The count of users

# BAD: Outdated/wrong (worse than no comment)
# Returns the user's full name
def get_display_name(user):
    return f"@{user.username}"  # Was changed to return handle

# BAD: Placeholder that was never filled
# Do the thing
def process():
    ...
```

---

## DOCUMENTATION FOR TESTS

Tests are documentation. Name them like documentation:

```javascript
// BAD — reveals nothing
test('test 1', () => { ... })
test('createUser', () => { ... })

// GOOD — states exact behavior being tested
test('createUser throws ValidationError when email is already registered', () => { ... })
test('createUser assigns the "member" role by default', () => { ... })
test('createUser returns the user with a server-generated ID', () => { ... })

// Structure: describe + it (reads as a sentence)
describe('sendMessage', () => {
  it('updates the conversation unread count', () => { ... })
  it('does not send push notification if recipient is online', () => { ... })
  it('throws NotFoundError if conversationId does not exist', () => { ... })
})
```

---

## AUDIT CHECKLIST

- [ ] Public API functions all have docstrings/JSDoc
- [ ] All parameters documented with type, description, and defaults
- [ ] Return type and value documented
- [ ] Exceptions/errors documented
- [ ] At least one `@example` per non-trivial public function
- [ ] No comments that describe what the code does (only why)
- [ ] No outdated comments (review alongside the code they describe)
- [ ] TODOs include owner + ticket reference
- [ ] Magic numbers have comments explaining their meaning
- [ ] Non-obvious algorithmic decisions explained
- [ ] Test names describe exact behavior as sentences
