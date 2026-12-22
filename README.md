# Self Growth App

A React Native mobile application for personal growth tracking, built with Expo and TypeScript.

## Features

- **Habit Tracking**: Create, track, and manage daily/weekly/monthly habits
- **To-Do Management**: Organize tasks with checklists, due dates, and difficulty levels
- **User Profiles**: Personalized user profiles with household and subject scoping
- **Household Management**: Multi-user households with member roles and subject tracking
- **Authentication**: Secure login and signup with JWT tokens via AWS Cognito
- **Onboarding**: 4-screen guided setup (Welcome → Profile → Household → Complete)

## Tech Stack

- **Framework**: React Native (0.81.5) with Expo (~54.0.33)
- **Language**: TypeScript (~5.9.2)
- **State Management**: React Query (TanStack Query v5), React Context
- **Navigation**: React Navigation v7
- **Styling**: StyleSheet with theme tokens
- **API Client**: Axios (v1.13.2)
- **Storage**: Expo SecureStore (tokens, scope, profile)
- **Testing**: Jest (~29.7.0) with ts-jest

## Project Structure

```
src/
├── auth/              # Authentication (AuthContext, authApi, tokenStorage)
├── core/              # Core utilities (API client, env config)
├── domain/models/     # Domain models (profile, household, householdMember,
│                      #   householdSubject, habit, todo)
├── features/
│   ├── habits/        # components, controllers, repositories, services
│   ├── households/    # controllers, repositories, services
│   │                  #   (household, householdMember, householdSubject)
│   ├── profile/       # repositories, services
│   └── todos/         # components, controllers, repositories, services
├── navigation/        # AuthStack, MainTabs, ToDoStack, HabitStack, CustomTabBar
├── scope/             # AppScopeContext, scopePath, useScopedApi
├── screens/
│   ├── auth/          # Login, Signup, ConfirmSignup
│   ├── habits/        # HabitList, CreateHabit, EditHabit, HabitScreen
│   ├── onboarding/    # Welcome, ProfileSetup, HouseholdSetup, OnboardingComplete
│   ├── todos/         # ToDo, CreateToDo, EditToDo
│   └── ProfileScreen.tsx
└── ui/
    ├── components/    # AppButton, Card, Badge, IconButton, Screen
    └── theme/         # colors, typography, spacing, radius, shadows, animations
```

## Path Aliases

```typescript
import { colors } from "@ui/theme/colors";
import { IHabit } from "@domain/models/habit";
import { useHabitListController } from "@features/habits/controllers/useHabitListController";
```

Available aliases: `@auth/*`, `@core/*`, `@domain/*`, `@features/*`, `@navigation/*`, `@scope/*`, `@screens/*`, `@ui/*`

## Local development

Use Node.js 22 or newer, npm, and Make. Expo CLI comes from the locked project dependencies. For a native launch, use an iOS Simulator on macOS, an Android emulator, or a compatible device.

```sh
make install
make run
```

Use `make ios` or `make android` to launch Expo for a simulator or emulator. The app reads its API base URL from [the environment configuration](src/core/config/env.ts) and currently points to a hosted development backend. Jest uses mocked API calls.

Run `make test` and `make typecheck` individually, or run `make -k check` to collect both results even if one fails. See [known bugs](docs/bugs.md#local-check-baseline) for existing failures and the [testing guide](docs/testing-guide.md) for coverage, watch mode, and focused runs.

## Architecture

### Feature Module Pattern

```
feature/
├── components/       # UI components
├── controllers/      # React Query hooks
├── repositories/     # API communication layer
├── services/         # Business logic layer
└── index.ts          # Barrel export
```

### Data Flow

```
Screen → Controller → Service → Repository → API Client → Backend
                ↓
            React Query Cache
```

### Scoping

Todo requests use the active household and subject in paths such as `/households/{hid}/subjects/{sid}/todos`. Authentication and profile requests use their own routes.

### Navigation Flow

```
RootNav
├── Not authenticated → AuthStack (Signup, Login, ConfirmSignup)
├── Authenticated, missing scope → OnboardingStack (4 screens)
└── Fully set up → MainTabs (ToDos, Habits, Profile)
```

## Design System

Elegant, calming design for adults focused on personal development. Special consideration for ADHD and anxiety.

- **Calming Palette**: Sage green, serene blue, soft purple
- **ADHD-Friendly**: Generous spacing, clear hierarchy, high line heights
- **Accessible**: 44x44px touch targets, high contrast

```typescript
import { colors, spacing, typography } from "@ui/theme";
import { AppButton, Card, Badge } from "@ui/components";
```

## Documentation

Start with the [documentation index](docs/README.md), [architecture overview](docs/architecture-overview.md), and [AGENTS.md](AGENTS.md).
