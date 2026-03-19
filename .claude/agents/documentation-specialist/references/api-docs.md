# API Documentation Reference

Load when: writing API reference docs, documenting REST endpoints, GraphQL schemas, SDK methods, CLI commands, or reviewing/improving existing API documentation.

---

## WHAT MAKES GOOD API DOCS

API docs have one job: let developers integrate without asking questions. Every ambiguity is a support ticket. Every missing example is a failed integration.

The test: *Can a developer who has never talked to your team successfully integrate using only the docs?*

---

## REST API ENDPOINT STRUCTURE

Every endpoint gets the same anatomy, in this order:

```markdown
## Endpoint Name

Brief description — what it does in one sentence and when to use it.

**Endpoint**
```http
POST /v1/users
```

**Authentication**
Bearer token required. See [Authentication](#authentication).

**Request**

Headers:
| Header | Value | Required |
|--------|-------|----------|
| `Authorization` | `Bearer {token}` | Yes |
| `Content-Type` | `application/json` | Yes |

Body:
| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `name` | `string` | Yes | — | Full name of the user |
| `email` | `string` | Yes | — | Valid email address |
| `role` | `string` | No | `"member"` | One of: `admin`, `member`, `viewer` |

**Example Request**
```http
POST /v1/users HTTP/1.1
Host: api.example.com
Authorization: Bearer sk_live_abc123
Content-Type: application/json

{
  "name": "Alice Chen",
  "email": "alice@example.com",
  "role": "admin"
}
```

**Response**

`201 Created`
```json
{
  "id": "usr_abc123",
  "name": "Alice Chen",
  "email": "alice@example.com",
  "role": "admin",
  "createdAt": "2025-03-04T14:22:00Z"
}
```

**Error Responses**

| Status | Code | Description |
|--------|------|-------------|
| `400` | `validation_error` | Request body failed validation |
| `409` | `email_exists` | An account with this email already exists |
| `422` | `invalid_role` | Role must be one of: admin, member, viewer |

**Code Examples**

```javascript
const user = await fetch('https://api.example.com/v1/users', {
  method: 'POST',
  headers: {
    'Authorization': `Bearer ${token}`,
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({ name: 'Alice Chen', email: 'alice@example.com' }),
})
  .then(res => res.json())
```

```python
import requests

user = requests.post(
    'https://api.example.com/v1/users',
    headers={'Authorization': f'Bearer {token}'},
    json={'name': 'Alice Chen', 'email': 'alice@example.com'},
).json()
```
```

---

## PARAMETER DOCUMENTATION RULES

**Types — be specific:**
```
✅ string (max 255 chars)
✅ integer (1–100)
✅ ISO 8601 datetime string
✅ UUID v4
✅ Array of strings

❌ string
❌ number
❌ date
```

**Defaults — always explicit:**
```
✅ Default: "member"
✅ Default: null
✅ Default: 5000 (milliseconds)

❌ Optional (implies no default, which may be wrong)
❌ — (use null or none explicitly)
```

**Enums — list all values:**
```
✅ One of: "asc", "desc"
✅ One of: "pending", "active", "suspended", "deleted"

❌ "a sort direction"
❌ "the status value"
```

**Constraints — state them:**
```
✅ 1–1000 (inclusive)
✅ At least 8 characters
✅ Must be a valid URL

❌ "a reasonable number"
❌ "not too short"
```

---

## AUTHENTICATION SECTION

Every API doc needs a clear auth section near the top:

```markdown
## Authentication

All requests require a Bearer token in the `Authorization` header:

```http
Authorization: Bearer sk_live_your_token_here
```

**Getting a token:** [Link to auth flow]

**Token types:**
| Prefix | Type | Use |
|--------|------|-----|
| `sk_live_` | Production | Live data |
| `sk_test_` | Test | Sandbox only |

**Token security:**
- Never expose tokens in client-side code
- Rotate tokens immediately if compromised: [Rotation guide]
- Tokens expire after 90 days (or never, for service accounts)
```

---

## ERROR DOCUMENTATION

Document errors as a first-class concern — not an afterthought.

### Error Response Format
Establish a consistent error envelope first, then document every error code:

```markdown
## Errors

All errors return a consistent format:

```json
{
  "error": {
    "code": "validation_error",
    "message": "The request body failed validation.",
    "details": [
      { "field": "email", "message": "Must be a valid email address" }
    ],
    "requestId": "req_xyz789"
  }
}
```

| Field | Description |
|-------|-------------|
| `code` | Machine-readable error code (see below) |
| `message` | Human-readable description |
| `details` | Array of field-level errors (validation errors only) |
| `requestId` | Include when contacting support |

### HTTP Status Codes

| Status | Meaning | When |
|--------|---------|------|
| `200` | OK | Successful GET, PATCH |
| `201` | Created | Successful POST |
| `204` | No Content | Successful DELETE |
| `400` | Bad Request | Malformed request syntax |
| `401` | Unauthorized | Missing or invalid token |
| `403` | Forbidden | Token valid but lacks permission |
| `404` | Not Found | Resource doesn't exist |
| `409` | Conflict | Resource state conflict |
| `422` | Unprocessable | Validation failure |
| `429` | Too Many Requests | Rate limit exceeded |
| `500` | Internal Server Error | Our fault — report with requestId |

### Error Codes

| Code | Status | Description |
|------|--------|-------------|
| `invalid_token` | 401 | Token is malformed or expired |
| `insufficient_permissions` | 403 | Token lacks required scope |
| `resource_not_found` | 404 | The requested resource ID doesn't exist |
| `validation_error` | 422 | Request body failed validation — see `details` |
| `rate_limit_exceeded` | 429 | Retry after `Retry-After` header value |
```

---

## PAGINATION

Always document pagination if it exists — undocumented pagination breaks integrations silently:

```markdown
## Pagination

List endpoints are paginated using cursor-based pagination.

**Request parameters:**
| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `limit` | integer | 20 | Results per page (1–100) |
| `after` | string | — | Cursor for next page (from previous response) |
| `before` | string | — | Cursor for previous page |

**Response envelope:**
```json
{
  "data": [...],
  "pagination": {
    "hasMore": true,
    "nextCursor": "cursor_abc123",
    "prevCursor": "cursor_xyz789",
    "total": 342
  }
}
```

**Iterating all pages:**
```javascript
async function* getAllUsers(token) {
  let cursor = null
  do {
    const params = new URLSearchParams({ limit: '100' })
    if (cursor) params.set('after', cursor)
    
    const res = await fetch(`/v1/users?${params}`, {
      headers: { Authorization: `Bearer ${token}` }
    }).then(r => r.json())
    
    yield* res.data
    cursor = res.pagination.hasMore ? res.pagination.nextCursor : null
  } while (cursor)
}
```
```

---

## RATE LIMITING

```markdown
## Rate Limits

| Plan | Requests | Window |
|------|----------|--------|
| Free | 100 | 1 minute |
| Pro | 1,000 | 1 minute |
| Enterprise | Custom | Custom |

**Headers on every response:**
```http
X-RateLimit-Limit: 1000
X-RateLimit-Remaining: 847
X-RateLimit-Reset: 1741100460
```

**Handling 429 errors:**
```javascript
if (response.status === 429) {
  const retryAfter = response.headers.get('Retry-After') // seconds
  await sleep(retryAfter * 1000)
  return retry(request)
}
```
```

---

## SDK METHOD DOCUMENTATION

For SDK/library methods, document with JSDoc or equivalent:

```javascript
/**
 * Creates a new user in the organization.
 *
 * @param {Object} params - User creation parameters
 * @param {string} params.name - Full name (required, max 255 chars)
 * @param {string} params.email - Email address (required, must be unique)
 * @param {'admin'|'member'|'viewer'} [params.role='member'] - User role
 * @returns {Promise<User>} The created user with generated ID and timestamps
 * @throws {ValidationError} If name or email are invalid
 * @throws {ConflictError} If email address is already registered
 *
 * @example
 * const user = await client.users.create({
 *   name: 'Alice Chen',
 *   email: 'alice@example.com',
 *   role: 'admin',
 * })
 * // → { id: 'usr_abc123', name: 'Alice Chen', ... }
 */
async create(params) { ... }
```

---

## CHANGELOG FORMAT FOR API BREAKING CHANGES

When an API change is breaking, it needs its own section in the changelog:

```markdown
## Breaking Changes in v2.0

### `POST /v1/users` — Required field added
The `organizationId` field is now required. Previously it defaulted to your primary organization.

**Before:**
```json
{ "name": "Alice", "email": "alice@example.com" }
```

**After:**
```json
{ "name": "Alice", "email": "alice@example.com", "organizationId": "org_abc" }
```

**Migration:** Add `organizationId` to all `createUser` calls. Your primary org ID is available at `/v1/me`.
```

---

## API DOC AUDIT CHECKLIST

- [ ] Every endpoint has a description explaining when to use it (not just what it does)
- [ ] All parameters documented with type, required/optional, default, constraints
- [ ] At least one full request/response example per endpoint
- [ ] Code examples in 2+ languages
- [ ] All error codes documented with explanations
- [ ] Authentication requirements stated on every endpoint
- [ ] Pagination documented if endpoints return lists
- [ ] Rate limits documented
- [ ] Breaking changes clearly marked
- [ ] Base URL and versioning explained
