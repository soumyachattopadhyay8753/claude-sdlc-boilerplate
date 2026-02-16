# Unit Test Template

## JavaScript/TypeScript (Jest)

```typescript
import { describe, it, expect, beforeEach, afterEach, jest } from '@jest/globals';
import { ModuleName } from '../src/module-name';

describe('ModuleName', () => {
  let instance: ModuleName;

  beforeEach(() => {
    // Setup: create fresh instance, reset mocks
    instance = new ModuleName();
  });

  afterEach(() => {
    // Cleanup: restore mocks, clear state
    jest.restoreAllMocks();
  });

  describe('methodName', () => {
    it('should [expected behavior] when [happy path condition]', () => {
      // Arrange
      const input = { /* valid input */ };

      // Act
      const result = instance.methodName(input);

      // Assert
      expect(result).toEqual(/* expected output */);
    });

    it('should [expected behavior] when [edge case]', () => {
      // Arrange → Act → Assert
    });

    it('should throw [ErrorType] when [invalid input]', () => {
      // Arrange
      const invalidInput = { /* invalid data */ };

      // Act & Assert
      expect(() => instance.methodName(invalidInput)).toThrow(ErrorType);
    });
  });
});
```

## Python (Pytest)

```python
import pytest
from src.module_name import ModuleName

class TestModuleName:
    """Tests for ModuleName."""

    @pytest.fixture
    def instance(self):
        """Create a fresh instance for each test."""
        return ModuleName()

    def test_method_name_happy_path(self, instance):
        """Should [expected behavior] when [condition]."""
        # Arrange
        input_data = {}

        # Act
        result = instance.method_name(input_data)

        # Assert
        assert result == expected_output

    def test_method_name_edge_case(self, instance):
        """Should [expected behavior] when [edge case]."""
        pass

    def test_method_name_raises_on_invalid_input(self, instance):
        """Should raise ValueError when [invalid condition]."""
        with pytest.raises(ValueError, match="expected message"):
            instance.method_name(invalid_input)
```
