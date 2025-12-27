//
//  TodoListView.swift
//  2square
//
//  Created by Dawid Stępień on 07/12/2025.
//

import SwiftUI

struct TodoListView: View {
    @StateObject var viewModel = TodoListViewModel()
    @State private var isAddingTodo = false

    var body: some View {
        List {
            ForEach(viewModel.todos) { todo in
                HStack {
                    Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                        .foregroundColor(todo.isCompleted ? .green : .red)
                    Text(todo.title)
                    Spacer()
                    Text(todo.dueDate, style: .date)
                }
                .onTapGesture {
                    viewModel.toggleIsCompleted(for: todo)
                }
            }
            .onDelete(perform: viewModel.deleteTodo)
        }
        .navigationTitle("TriageToDo")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    isAddingTodo = true
                }) {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $isAddingTodo) {
            AddTodoView()
                .environmentObject(viewModel)
        }
    }
}

#Preview {
    NavigationView {
        TodoListView()
    }
}
