  # Users Directory App

A modern Jac client-side application that displays a users directory fetched from an API. Built with React, TanStack Query, and Jac's seamless TypeScript integration.

## 📝 Description

This application demonstrates the power of Jac's client-side capabilities by creating a responsive users directory. It fetches user data from the JSONPlaceholder API and displays it in an elegant card-based grid layout with loading states and error handling.

**Key Features:**
- Async data fetching with TanStack Query
- Automatic caching and refetching

## UI Preview

![Application UI](assets/ui-screenshot.png)

## Project Structure

```
my/
├── jac.toml              # Project configuration with dependencies
├── src/                  # Source files
│   ├── app.jac           # Main application with Users component
│   └── components/       # Reusable components (TypeScript/React)
├── assets/               # Static assets (images, fonts, etc.)
└── build/                # Build output (auto-generated)
```

## Getting Started

### Prerequisites
- Jac runtime installed
- Node.js and npm (for client-side dependencies)

### Installation

1. Install dependencies:
```bash
jac add --cl @tanstack/react-query react
```

2. Start the development server:
```bash
jac serve src/app.jac
```

3. Open your browser and navigate to the local server URL

