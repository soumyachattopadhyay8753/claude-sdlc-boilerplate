# Integration Test Template

## API Endpoint Tests (Jest + Supertest)

```typescript
import request from 'supertest';
import { app } from '../src/app';
import { db } from '../src/db';

describe('POST /api/v1/resources', () => {
  beforeAll(async () => {
    await db.migrate.latest();
  });

  afterEach(async () => {
    await db('resources').truncate();
  });

  afterAll(async () => {
    await db.destroy();
  });

  it('should create resource and return 201', async () => {
    const payload = { name: 'Test Resource', type: 'example' };

    const response = await request(app)
      .post('/api/v1/resources')
      .set('Authorization', `Bearer ${validToken}`)
      .send(payload)
      .expect(201);

    expect(response.body.data).toMatchObject({ name: 'Test Resource' });
    expect(response.body.data.id).toBeDefined();
  });

  it('should return 400 for invalid input', async () => {
    const response = await request(app)
      .post('/api/v1/resources')
      .set('Authorization', `Bearer ${validToken}`)
      .send({ /* missing required fields */ })
      .expect(400);

    expect(response.body.error.code).toBe('VALIDATION_ERROR');
  });

  it('should return 401 without authentication', async () => {
    await request(app)
      .post('/api/v1/resources')
      .send({ name: 'Test' })
      .expect(401);
  });

  it('should return 403 without proper permissions', async () => {
    await request(app)
      .post('/api/v1/resources')
      .set('Authorization', `Bearer ${readOnlyToken}`)
      .send({ name: 'Test' })
      .expect(403);
  });
});
```

## Python (Pytest + TestClient)

```python
import pytest
from fastapi.testclient import TestClient
from src.main import app

client = TestClient(app)

class TestResourceEndpoints:
    def test_create_resource_success(self, auth_headers):
        response = client.post(
            "/api/v1/resources",
            json={"name": "Test", "type": "example"},
            headers=auth_headers,
        )
        assert response.status_code == 201
        assert response.json()["data"]["name"] == "Test"

    def test_create_resource_validation_error(self, auth_headers):
        response = client.post(
            "/api/v1/resources",
            json={},
            headers=auth_headers,
        )
        assert response.status_code == 400

    def test_create_resource_unauthorized(self):
        response = client.post("/api/v1/resources", json={"name": "Test"})
        assert response.status_code == 401
```
