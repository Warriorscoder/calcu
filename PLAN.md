# WarriourApp - 50 PR Master Implementation Plan (Flutter)

This document contains the 5-day execution plan to build the **Personal To-Do List App** in Flutter. 
The plan is divided into **50 Atomic Pull Requests (10 PRs per day)** designed to prevent merge conflicts through strict file isolation and stacked daily branching.

---

## Architecture Overview

```text
lib/
├── core/           # Constants, Theme, Errors, Storage Engine
├── domain/         # Entities, Repository Interfaces, Use Cases
├── data/           # Models, Data Sources, Repository Implementations
└── presentation/   # State Management (Bloc/Cubit), Atomic Widgets, Screens
```

---

## Branching & Commit Guidelines

### 1. Daily Stacked Branching Workflow (Prevents Missing Dependency Errors)
To work smoothly on 10 PRs per day without waiting for individual merges or running into missing symbol errors:

- **Start of Day**: 
  Checkout `main` and pull latest changes:
  ```bash
  git checkout main
  git pull origin main
  ```

- **Branching Chain for the Day**:
  - **PR 1 of Day**: Create branch from `main`
    ```bash
    git checkout main
    git checkout -b <branch-1-name>
    ```
  - **PR 2 of Day**: Create branch from **PR 1's branch**
    ```bash
    git checkout <branch-1-name>
    git checkout -b <branch-2-name>
    ```
  - **PR 3 of Day**: Create branch from **PR 2's branch**
    ```bash
    git checkout <branch-2-name>
    git checkout -b <branch-3-name>
    ```
  - Repeat this chain up to **PR 10 of the Day** (e.g., `branch-10` created from `branch-9`).

- **Merging Order**:
  Merge PRs in sequential order (`branch-1` -> `main`, `branch-2` -> `main`, ..., `branch-10` -> `main`).

---

### 2. Human English Naming Rules (No AI Signatures)

- **Branch Names**: Use simple, lowercase, hyphenated human English words.  
  - **Good**: `add-task-model`, `setup-app-theme`, `build-task-tile`, `add-search-bar`  
  - **Avoid**: `feature/day1-pr05-task-entity-v1`, `ai-generated-branch-99`

- **Commit Messages**: Use standard, natural developer commit phrasing.  
  - **Good**: `add task model and JSON methods`, `create header widget for todo list`, `add swipe to delete action`  
  - **Avoid**: `[AI] PR-05: Implement domain entity task with Equatable props`

---

## 5-Day / 50 PR Schedule

### DAY 1: Project Infrastructure, Architecture & Core Domain (PR #1 - #10)

- [x] **PR #1**: Base project dependencies  
  - **Branch**: `setup-flutter-dependencies`  
  - **Commit**: `add core project dependencies in pubspec`
- [x] **PR #2**: Linting configuration  
  - **Branch**: `add-lint-rules`  
  - **Commit**: `add analysis options and strict linter rules`
- [x] **PR #3**: Core UI constants  
  - **Branch**: `add-core-constants`  
  - **Commit**: `add app colors strings and layout constants`
- [x] **PR #4**: App Theme configuration  
  - **Branch**: `setup-app-theme`  
  - **Commit**: `add light and dark theme configurations`
- [x] **PR #5**: Domain Entity `Task`  
  - **Branch**: `add-task-entity`  
  - **Commit**: `create task domain entity`
- [x] **PR #6**: Repository Contract `TaskRepository`  
  - **Branch**: `add-task-repository-interface`  
  - **Commit**: `add task repository interface`
- [x] **PR #7**: Core Failure classes  
  - **Branch**: `add-failure-classes`  
  - **Commit**: `add core failure and exception handling`
- [x] **PR #8**: Task Filter Enum  
  - **Branch**: `add-task-filter-enum`  
  - **Commit**: `add task filter enum for all pending completed`
- [x] **PR #9**: Service Locator setup  
  - **Branch**: `setup-service-locator`  
  - **Commit**: `add dependency injection locator`
- [x] **PR #10**: Get Tasks Use Case  
  - **Branch**: `add-get-tasks-usecase`  
  - **Commit**: `add get tasks use case`

---

### DAY 2: Data Layer & Local Storage Engine (PR #11 - #20)

- [ ] **PR #11**: `TaskModel` data class  
  - **Branch**: `add-task-model`  
  - **Commit**: `add task model with JSON serialization`
- [ ] **PR #12**: Local Data Source interface  
  - **Branch**: `add-local-datasource-interface`  
  - **Commit**: `add task local data source contract`
- [ ] **PR #13**: Storage client wrapper  
  - **Branch**: `add-storage-client`  
  - **Commit**: `add shared preferences storage client`
- [ ] **PR #14**: Local Data Source implementation  
  - **Branch**: `add-local-datasource-impl`  
  - **Commit**: `implement local data source storage CRUD`
- [ ] **PR #15**: Repository implementation  
  - **Branch**: `add-task-repository-impl`  
  - **Commit**: `implement task repository with local source`
- [ ] **PR #16**: Add Task Use Case  
  - **Branch**: `add-add-task-usecase`  
  - **Commit**: `add use case to create new task`
- [ ] **PR #17**: Toggle Task Use Case  
  - **Branch**: `add-toggle-task-usecase`  
  - **Commit**: `add use case to toggle task completion`
- [ ] **PR #18**: Delete Task Use Case  
  - **Branch**: `add-delete-task-usecase`  
  - **Commit**: `add use case to delete task`
- [ ] **PR #19**: Clear Completed Use Case  
  - **Branch**: `add-clear-completed-usecase`  
  - **Commit**: `add use case to clear completed tasks`
- [ ] **PR #20**: Data layer unit tests  
  - **Branch**: `add-data-layer-tests`  
  - **Commit**: `add unit tests for task model and local data source`

---

### DAY 3: State Management & Presentation Layer Base (PR #21 - #30)

- [ ] **PR #21**: Task State definitions  
  - **Branch**: `add-task-states`  
  - **Commit**: `add task UI states`
- [ ] **PR #22**: Task Event definitions  
  - **Branch**: `add-task-events`  
  - **Commit**: `add task BLoC events`
- [ ] **PR #23**: Task BLoC implementation  
  - **Branch**: `add-task-bloc`  
  - **Commit**: `implement task bloc logic`
- [ ] **PR #24**: Custom Button component  
  - **Branch**: `add-custom-button-widget`  
  - **Commit**: `add reusable custom button widget`
- [ ] **PR #25**: Custom Input Field component  
  - **Branch**: `add-custom-input-field`  
  - **Commit**: `add reusable custom text field widget`
- [ ] **PR #26**: Todo Header component  
  - **Branch**: `add-todo-header-widget`  
  - **Commit**: `add todo header widget with app title`
- [ ] **PR #27**: Task Input Bar component  
  - **Branch**: `add-task-input-bar`  
  - **Commit**: `add task input bar with add button`
- [ ] **PR #28**: Task Tile component  
  - **Branch**: `add-task-tile-widget`  
  - **Commit**: `add task tile widget with checkbox and delete button`
- [ ] **PR #29**: Empty Tasks View component  
  - **Branch**: `add-empty-tasks-view`  
  - **Commit**: `add empty state view for no tasks`
- [ ] **PR #30**: Main Todo List Screen layout  
  - **Branch**: `add-todo-list-screen`  
  - **Commit**: `build main todo list screen layout`

---

### DAY 4: Enhanced Features - Filtering, Search & Theme Switching (PR #31 - #40)

- [ ] **PR #31**: Filter event handling in BLoC  
  - **Branch**: `add-filter-bloc-event`  
  - **Commit**: `add task filter state logic`
- [ ] **PR #32**: Task Filter Tab Bar component  
  - **Branch**: `add-filter-tab-bar`  
  - **Commit**: `add task filter tab bar widget`
- [ ] **PR #33**: Search event handling in BLoC  
  - **Branch**: `add-search-bloc-event`  
  - **Commit**: `add task search filtering state`
- [ ] **PR #34**: Search Bar component  
  - **Branch**: `add-search-bar-widget`  
  - **Commit**: `add search bar widget for filtering tasks`
- [ ] **PR #35**: Summary Card component  
  - **Branch**: `add-summary-card-widget`  
  - **Commit**: `add task summary progress card`
- [ ] **PR #36**: Clear Completed Action Bar component  
  - **Branch**: `add-clear-completed-bar`  
  - **Commit**: `add action bar for clearing completed tasks`
- [ ] **PR #37**: Delete Confirmation Dialog component  
  - **Branch**: `add-delete-dialog`  
  - **Commit**: `add delete confirmation dialog`
- [ ] **PR #38**: Theme Cubit state management  
  - **Branch**: `add-theme-cubit`  
  - **Commit**: `add theme cubit for light dark mode switching`
- [ ] **PR #39**: Theme Switcher button  
  - **Branch**: `add-theme-toggle-button`  
  - **Commit**: `add theme toggle button in header`
- [ ] **PR #40**: SnackBar feedback service  
  - **Branch**: `add-snackbar-service`  
  - **Commit**: `add snackbar feedback for task actions`

---

### DAY 5: Animations, Testing, CI/CD & Final Release (PR #41 - #50)

- [ ] **PR #41**: Animated List transitions  
  - **Branch**: `add-list-animations`  
  - **Commit**: `add animated list for task additions and removals`
- [ ] **PR #42**: Micro-interaction animations  
  - **Branch**: `add-tile-animations`  
  - **Commit**: `add checkbox bounce and strikethrough animation`
- [ ] **PR #43**: Swipe-to-Delete feature  
  - **Branch**: `add-swipe-to-delete`  
  - **Commit**: `add dismissible swipe to delete gesture`
- [ ] **PR #44**: Use case unit tests  
  - **Branch**: `add-usecase-tests`  
  - **Commit**: `add unit tests for task domain use cases`
- [ ] **PR #45**: Task BLoC unit tests  
  - **Branch**: `add-bloc-tests`  
  - **Commit**: `add unit tests for task bloc`
- [ ] **PR #46**: Widget UI tests  
  - **Branch**: `add-widget-tests`  
  - **Commit**: `add widget tests for task tile and input bar`
- [ ] **PR #47**: Golden tests for light/dark mode  
  - **Branch**: `add-golden-tests`  
  - **Commit**: `add golden tests for todo screen`
- [ ] **PR #48**: Integration tests  
  - **Branch**: `add-integration-test`  
  - **Commit**: `add end to end integration test`
- [ ] **PR #49**: GitHub Actions CI workflow  
  - **Branch**: `setup-github-actions`  
  - **Commit**: `add github actions workflow for test and analyze`
- [ ] **PR #50**: Final Polish & 1.0.0 Release  
  - **Branch**: `prepare-release-v1`  
  - **Commit**: `polish UI update launcher icons and bump version to 1.0.0`
