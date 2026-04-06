# SwiftUI Todo App 

A simple Swift + SwiftUI iOS app where users can:

- Add tasks
- Delete tasks
- Mark tasks as completed

This project is meant to teach the essentials:

- Swift basics (structs, `Identifiable`)
- SwiftUI basics (`View`, `@State`)
- List rendering (`List`, `ForEach`)

## Features

- Add a new task using a `TextField` + `Button`
- Toggle completion for each task
- Delete tasks using swipe-to-delete (or `Edit` mode)

## What you'll learn

- `@State` for local view state (task list + input text)
- `List` + `ForEach` with `Identifiable` models
- Updating an array-backed model in SwiftUI

## Project files

- `TodoApp.swift`: App entry point (`@main`)
- `ContentView.swift`: UI + all `@State` logic
- `TodoItem.swift`: Task model (`Identifiable`)

## How to run (Xcode)

1. Open Xcode and create a new project:
   - iOS → App
   - Interface: SwiftUI
   - Language: Swift
2. Replace the generated files:
   - Replace your generated `...App.swift` with `TodoApp.swift`
   - Replace your generated `ContentView.swift` with `ContentView.swift`
3. Add `TodoItem.swift` to the project.
4. Build and run on a simulator/device.

Note: If your new project’s app name differs from `TodoApp`, you can keep the filenames the same—just ensure there is only one `@main` App entry point in the project.

