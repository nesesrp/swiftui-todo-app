import SwiftUI

struct ContentView: View {
    @State private var newTaskTitle: String = ""
    @State private var tasks: [TodoItem] = [
        TodoItem(title: "Learn SwiftUI basics", isCompleted: false),
        TodoItem(title: "Add / delete tasks", isCompleted: true)
    ]

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                inputSection
                tasksList
            }
            .padding()
            .navigationTitle("Todo")
            .toolbar {
                // Allows swipe-to-delete and delete controls in the List.
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
            }
        }
    }

    private var inputSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Add a task")
                .font(.headline)

            HStack(spacing: 12) {
                TextField(
                    "Type your task...",
                    text: $newTaskTitle,
                    prompt: Text("e.g., Buy groceries")
                )
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.sentences)
                .disableAutocorrection(true)
                .submitLabel(.done)
                .onSubmit(addTask)

                Button {
                    addTask()
                } label: {
                    Label("Add", systemImage: "plus")
                }
                .disabled(!canAddTask)
            }
        }
    }

    private var tasksList: some View {
        List {
            ForEach(tasks) { task in
                TodoRow(
                    task: task,
                    toggleCompletion: { toggleCompletion(for: task.id) }
                )
            }
            .onDelete(perform: deleteTasks)
        }
        .listStyle(.insetGrouped)
    }

    private var canAddTask: Bool {
        !newTaskTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private func addTask() {
        let trimmed = newTaskTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        tasks.append(TodoItem(title: trimmed))
        newTaskTitle = ""
    }

    private func deleteTasks(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }

    private func toggleCompletion(for id: UUID) {
        guard let index = tasks.firstIndex(where: { $0.id == id }) else { return }
        tasks[index].isCompleted.toggle()
    }
}

private struct TodoRow: View {
    let task: TodoItem
    let toggleCompletion: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: toggleCompletion) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(task.isCompleted ? .green : .secondary)
                    .font(.title3)
            }
            .buttonStyle(.plain)

            Text(task.title)
                .strikethrough(task.isCompleted, color: .secondary)
                .foregroundStyle(task.isCompleted ? .secondary : .primary)

            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}

