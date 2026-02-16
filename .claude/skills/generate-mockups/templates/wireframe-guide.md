# Wireframe Guide

## Structure

Each wireframe HTML file should follow this structure:

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>[Screen Name] — Wireframe</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">
  <!-- Header with navigation context -->
  <header>...</header>

  <!-- Main content area -->
  <main>
    <!-- Annotated components -->
  </main>

  <!-- Footer if applicable -->
  <footer>...</footer>
</body>
</html>
```

## Annotation Conventions

- Use `<!-- COMPONENT: Name -->` comments to mark components
- Use `<!-- STATE: Default/Loading/Error/Empty -->` to show different states
- Use `<!-- INTERACTION: description -->` for interaction notes
- Use `<!-- A11Y: note -->` for accessibility annotations

## Responsive Approach

- Mobile-first: base layout for small screens
- Use Tailwind responsive prefixes: `md:`, `lg:`, `xl:`
- Test at: 375px (mobile), 768px (tablet), 1024px (desktop)
