# React Query Caching Implementation

## Overview
This implementation uses React Query (TanStack Query) to cache API calls and reduce database queries. The caching system provides:

- **Automatic caching** of API responses
- **Background refetching** when data becomes stale
- **Optimistic updates** for better UX
- **Deduplication** of identical requests
- **Error handling** and retry logic

## Key Features

### 1. Query Client Configuration
- **Stale Time**: 5 minutes (data stays fresh for 5 minutes)
- **Garbage Collection Time**: 10 minutes (cached data is kept for 10 minutes)
- **Retry**: 1 attempt on failure
- **Refetch on Window Focus**: Disabled to prevent unnecessary API calls

### 2. Custom Hooks

#### `useControlStatus(slugs: string[])`
- Fetches readiness and owner data for multiple controls
- Used by ColCard components
- Caches results by slug array

#### `useControlData(slug: string)`
- Fetches detailed control data for a single control
- Used by ControlEditor component
- Caches results by individual slug

#### `useUpdateControl()`
- Handles control data updates
- Automatically invalidates related caches
- Provides optimistic updates

#### `useCurrentUser()`
- Caches current user data
- 10-minute stale time for user data

### 3. Cache Invalidation
When a control is updated:
- The specific control's data is invalidated
- All control status queries are invalidated
- This ensures UI consistency across components

## Benefits

1. **Reduced API Calls**: Data is cached and reused across components
2. **Better Performance**: No duplicate requests for the same data
3. **Improved UX**: Instant loading for cached data
4. **Automatic Background Updates**: Data refreshes when stale
5. **Error Resilience**: Built-in retry and error handling

## Usage

The caching is transparent to components. Simply use the custom hooks:

```tsx
// In ColCard component
const { data, isLoading, error } = useControlStatus(slugs);

// In ControlEditor component
const { data: controlData } = useControlData(slug);
const updateControl = useUpdateControl();
```

## Development Tools

React Query DevTools are included for debugging:
- View cache state
- Inspect queries
- Manually trigger refetches
- Monitor query performance

Access via the floating button in the bottom-left corner during development.
