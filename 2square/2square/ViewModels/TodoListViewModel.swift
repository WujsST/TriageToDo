//
//  TodoListViewModel.swift
//  2square
//
//  Created by Dawid Stępień on 07/12/2025.
//

import Foundation
import Combine
import SwiftUI

class TodoListViewModel: ObservableObject {
    @Published var todos: [Todo] = []

    init() {
        getTodos()
    }

    func getTodos() {
        self.todos = MockDataService.getTodos()
    }

    func addTodo(title: String, dueDate: Date) {
        let newTodo = Todo(id: UUID(), title: title, isCompleted: false, dueDate: dueDate)
        todos.append(newTodo)
        print(todos)
    }

    func toggleIsCompleted(for todo: Todo) {
        if let index = todos.firstIndex(where: { $0.id == todo.id }) {
            todos[index].isCompleted.toggle()
        }
        print(todos)
    }

    func deleteTodo(at offsets: IndexSet) {
        todos.remove(atOffsets: offsets)
        print(todos)
    }
}
