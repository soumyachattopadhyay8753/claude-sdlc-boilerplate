# API Endpoint Template

## Structure

```
1. Input validation (schema)
2. Authentication check
3. Authorization check
4. Call service layer
5. Format response
6. Error handling wrapper
```

## TypeScript (Express)

```typescript
import { Router, Request, Response, NextFunction } from 'express';
import { z } from 'zod';
import { authenticate } from '../middleware/auth';
import { authorize } from '../middleware/authorize';
import { ResourceService } from '../services/resource-service';
import { ValidationError, NotFoundError } from '../errors';

const router = Router();

const CreateResourceSchema = z.object({
  name: z.string().min(1).max(255),
  type: z.enum(['typeA', 'typeB']),
  description: z.string().optional(),
});

/**
 * Create a new resource.
 * @route POST /api/v1/resources
 */
router.post(
  '/',
  authenticate,
  authorize('resources:create'),
  async (req: Request, res: Response, next: NextFunction) => {
    try {
      const parsed = CreateResourceSchema.safeParse(req.body);
      if (!parsed.success) {
        throw new ValidationError('Invalid input', parsed.error.issues);
      }

      const resource = await ResourceService.create(parsed.data, req.user.id);
      res.status(201).json({ data: resource });
    } catch (error) {
      next(error);
    }
  }
);

export default router;
```
