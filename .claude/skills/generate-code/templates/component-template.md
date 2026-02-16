# React Component Template

```tsx
import React, { useState, useEffect } from 'react';

/** Props for the ResourceCard component. */
interface ResourceCardProps {
  /** The resource to display. */
  resource: Resource;
  /** Callback when the edit button is clicked. */
  onEdit?: (id: string) => void;
  /** Callback when the delete button is clicked. */
  onDelete?: (id: string) => void;
}

/** Displays a single resource with edit and delete actions. */
export const ResourceCard: React.FC<ResourceCardProps> = ({
  resource,
  onEdit,
  onDelete,
}) => {
  const [isDeleting, setIsDeleting] = useState(false);

  const handleDelete = async () => {
    setIsDeleting(true);
    try {
      await onDelete?.(resource.id);
    } finally {
      setIsDeleting(false);
    }
  };

  return (
    <article
      className="resource-card"
      aria-label={`Resource: ${resource.name}`}
    >
      <h3>{resource.name}</h3>
      <p>{resource.description}</p>

      <div role="group" aria-label="Resource actions">
        {onEdit && (
          <button
            onClick={() => onEdit(resource.id)}
            aria-label={`Edit ${resource.name}`}
          >
            Edit
          </button>
        )}
        {onDelete && (
          <button
            onClick={handleDelete}
            disabled={isDeleting}
            aria-label={`Delete ${resource.name}`}
          >
            {isDeleting ? 'Deleting...' : 'Delete'}
          </button>
        )}
      </div>
    </article>
  );
};

export default ResourceCard;
```
