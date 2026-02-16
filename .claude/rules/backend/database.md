---
paths:
  - "src/models/**/*"
  - "src/repositories/**/*"
  - "src/db/**/*"
  - "src/migrations/**/*"
---

# Database Rules

## Migrations
- Every schema change requires a migration file
- Migrations must be reversible (include up AND down)
- Never modify an existing migration that's been applied — create a new one
- Test migrations on a copy of production data before deploying
- Name migrations descriptively: `20240115_add_user_email_index`

## Queries
- Use parameterized queries — NEVER string concatenation for SQL
- Use the ORM/query builder for standard operations
- Raw SQL only when the ORM can't express the query efficiently
- Always include WHERE clauses on UPDATE and DELETE (no full-table updates)
- Use transactions for operations that modify multiple tables

## Schema Design
- Every table has a primary key (prefer UUID over auto-increment for distributed systems)
- Include `created_at` and `updated_at` timestamps on all tables
- Use foreign keys and enforce referential integrity
- Index columns used in WHERE, JOIN, and ORDER BY clauses
- Use appropriate data types (don't store dates as strings)
- Add NOT NULL constraints where applicable

## Performance
- Profile queries that take > 100ms
- Avoid SELECT * — specify only needed columns
- Use pagination for all list queries
- Implement connection pooling
- Use read replicas for heavy read workloads
- Cache frequently accessed, rarely changing data

## Data Integrity
- Validate data at the application layer AND database layer
- Use database constraints (unique, check, foreign key)
- Implement soft deletes for important data (add `deleted_at` column)
- Back up data before running destructive migrations
