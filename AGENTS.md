# Self-Growth Client

- Use `App.tsx` as the application entry point when tracing auth, onboarding, and navigation. Keep screens focused on UI, controllers on React Query, services on feature rules, and repositories on API requests.
- Use `src/scope/` helpers for household- and subject-scoped paths. Keep scope in query keys where needed and preserve auth storage and cache cleanup behavior.
- Reuse shared components and theme tokens in `src/ui/`. Update TypeScript, Babel, and Jest alias mappings together when aliases change.
- Run `make test` and `make typecheck`. Use mock API calls in Jest and record baseline issues in [known bugs](docs/bugs.md). Keep credentials out of app config and logs.
- Check the backend implementation before changing API contracts. Update the [documentation index](docs/README.md) when adding a guide. Obtain explicit authorization before publishing, committing, or pushing.
