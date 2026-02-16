---
paths:
  - "src/api/**/*"
  - "src/routes/**/*"
  - "src/controllers/**/*"
  - "src/endpoints/**/*"
---

# API Design Rules

## RESTful Conventions
- Use nouns for resources: `/users`, `/orders` — not `/getUsers`, `/createOrder`
- Use HTTP methods correctly: GET (read), POST (create), PUT (full update), PATCH (partial update), DELETE (remove)
- Use plural nouns: `/users/123` not `/user/123`
- Nested resources for relationships: `/users/123/orders`
- Maximum 3 levels of nesting — flatten beyond that

## Request Validation
- Validate all request bodies with schema validation (Zod, Joi, Pydantic)
- Validate query parameters and path parameters
- Return 400 with specific error messages for invalid input
- Strip unknown fields from requests (strict schemas)

## Response Format
Use consistent response structure:

```json
{
  "data": {},
  "meta": {
    "page": 1,
    "limit": 20,
    "total": 100
  }
}
```

Error responses:
```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Human-readable error message",
    "details": [
      { "field": "email", "message": "Invalid email format" }
    ]
  }
}
```

## Status Codes
- 200: Success (GET, PUT, PATCH)
- 201: Created (POST)
- 204: No Content (DELETE)
- 400: Bad Request (validation errors)
- 401: Unauthorized (missing or invalid credentials)
- 403: Forbidden (valid credentials, insufficient permissions)
- 404: Not Found
- 409: Conflict (duplicate resource)
- 422: Unprocessable Entity (semantic validation)
- 429: Too Many Requests (rate limited)
- 500: Internal Server Error (unexpected failures)

## Pagination
- Use cursor-based pagination for large datasets
- Support `limit` and `cursor` query parameters
- Include pagination metadata in response
- Default limit: 20, maximum limit: 100

## Versioning
- Version in URL path: `/api/v1/users`
- Maintain backward compatibility within a version
- Deprecate old versions with notice period
