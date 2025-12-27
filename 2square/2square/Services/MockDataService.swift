//
//  MockDataService.swift
//  2square
//
//  Created by Dawid Stępień on 07/12/2025.
//

import Foundation

class MockDataService {
    static func getTodos() -> [Todo] {
        return [
            Todo(id: UUID(), title: "First todo", isCompleted: false, dueDate: Date()),
            Todo(id: UUID(), title: "Second todo", isCompleted: true, dueDate: Date()),
            Todo(id: UUID(), title: "Third todo", isCompleted: false, dueDate: Date())
        ]
    }
}
