# OWASP Top 10 (2021) — Security Review Checklist

## A01: Broken Access Control

**Check for:**
- Missing authentication on protected endpoints
- Missing authorization (role/permission) checks
- Insecure Direct Object References (IDOR) — user can access others' data by changing ID
- Missing function-level access control
- CORS misconfiguration (overly permissive)
- Directory traversal in file handling

**Grep patterns:**
```
// Look for endpoints without auth middleware
app.get|app.post|app.put|app.delete without authenticate/authorize
// Look for direct ID usage without ownership check
findById(req.params.id) without checking req.user
```

## A02: Cryptographic Failures

**Check for:**
- Sensitive data transmitted without TLS
- Weak hashing algorithms (MD5, SHA1 for passwords)
- Hardcoded encryption keys
- Sensitive data stored in plaintext
- Missing encryption for PII at rest

## A03: Injection

**Check for:**
- SQL injection: string concatenation in queries
- Command injection: user input in shell commands
- XSS: unescaped user content in HTML output
- LDAP injection, XML injection, template injection

**Grep patterns:**
```
// SQL injection
query(`SELECT.*${  |  "SELECT.*" +
// Command injection
exec(.*req\.|child_process.*req\.
// XSS
innerHTML|dangerouslySetInnerHTML|v-html
```

## A04: Insecure Design

**Check for:**
- Missing rate limiting on sensitive endpoints (login, registration, password reset)
- No input size limits
- Missing CAPTCHA on public forms
- Predictable resource IDs (sequential integers)
- Missing business logic validation

## A05: Security Misconfiguration

**Check for:**
- Debug mode enabled in production configs
- Default credentials or passwords
- Unnecessary features enabled
- Missing security headers
- Overly permissive CORS (`Access-Control-Allow-Origin: *`)
- Stack traces exposed in error responses

## A06: Vulnerable and Outdated Components

**Check for:**
- Dependencies with known CVEs (`npm audit`, `pip-audit`)
- Outdated major versions with security patches
- Unmaintained packages
- Licenses that conflict with project requirements

## A07: Identification and Authentication Failures

**Check for:**
- Weak password requirements
- Missing brute-force protection
- Session tokens in URLs
- Sessions not invalidated on logout
- Missing MFA for sensitive operations
- Password stored in plaintext

## A08: Software and Data Integrity Failures

**Check for:**
- Insecure deserialization of user input
- Missing integrity checks on downloaded dependencies
- Missing signature verification on updates
- CI/CD pipeline without integrity verification

## A09: Security Logging and Monitoring Failures

**Check for:**
- Authentication events not logged
- Authorization failures not logged
- Sensitive data in log entries (passwords, tokens)
- No alerting on suspicious activity
- Missing request ID for traceability

## A10: Server-Side Request Forgery (SSRF)

**Check for:**
- User-controlled URLs in server-side requests
- Missing URL validation/allowlisting
- Access to internal network from user input
- Missing network segmentation
