# Service Layer Template

## TypeScript

```typescript
import { db } from '../db';
import { NotFoundError, ConflictError } from '../errors';
import { logger } from '../utils/logger';

interface CreateResourceInput {
  name: string;
  type: 'typeA' | 'typeB';
  description?: string;
}

interface Resource {
  id: string;
  name: string;
  type: string;
  description: string | null;
  createdAt: Date;
  updatedAt: Date;
}

/**
 * Service for managing resources.
 * Handles business logic and data access.
 */
export class ResourceService {
  /**
   * Create a new resource.
   * @throws ConflictError if resource with same name exists
   */
  static async create(input: CreateResourceInput, userId: string): Promise<Resource> {
    const existing = await db('resources').where({ name: input.name }).first();
    if (existing) {
      throw new ConflictError(`Resource with name '${input.name}' already exists`);
    }

    const [resource] = await db('resources')
      .insert({ ...input, created_by: userId })
      .returning('*');

    logger.info('Resource created', { resourceId: resource.id, userId });
    return resource;
  }

  /**
   * Find a resource by ID.
   * @throws NotFoundError if resource doesn't exist
   */
  static async findById(id: string): Promise<Resource> {
    const resource = await db('resources').where({ id }).first();
    if (!resource) {
      throw new NotFoundError(`Resource ${id} not found`);
    }
    return resource;
  }
}
```

## Python

```python
from dataclasses import dataclass
from typing import Optional
from src.db import db
from src.errors import NotFoundError, ConflictError
from src.utils.logger import logger

@dataclass
class CreateResourceInput:
    name: str
    type: str
    description: Optional[str] = None

class ResourceService:
    """Service for managing resources."""

    @staticmethod
    async def create(input: CreateResourceInput, user_id: str) -> dict:
        """Create a new resource. Raises ConflictError if name exists."""
        existing = await db.resources.find_one({"name": input.name})
        if existing:
            raise ConflictError(f"Resource '{input.name}' already exists")

        resource = await db.resources.insert_one({**vars(input), "created_by": user_id})
        logger.info("Resource created", resource_id=str(resource.id), user_id=user_id)
        return resource
```
