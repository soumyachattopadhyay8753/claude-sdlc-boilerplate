# Performance Rules

## Database
- Always use indexes on columns used in WHERE, JOIN, and ORDER BY clauses
- Avoid N+1 query patterns — use eager loading or batch queries
- Paginate all list endpoints — never return unbounded result sets
- Use database connection pooling
- Profile slow queries (> 100ms) and optimize them

## API
- API response time target: < 200ms for simple operations, < 1s for complex
- Implement caching for frequently accessed, rarely changing data
- Use compression (gzip/brotli) for API responses
- Implement pagination with cursor-based pagination for large datasets
- Use streaming for large file downloads

## Frontend
- Lazy load components and routes that aren't immediately visible
- Optimize images (compress, use appropriate formats, lazy load below fold)
- Minimize bundle size — use tree shaking and code splitting
- Use React.memo / useMemo / useCallback for expensive renders
- Avoid unnecessary re-renders — check with React DevTools profiler

## General
- Prefer async operations over blocking calls
- Use worker threads for CPU-intensive operations
- Implement timeouts for all external calls (HTTP, database, etc.)
- Monitor memory usage — fix memory leaks
- Log performance metrics for critical operations
