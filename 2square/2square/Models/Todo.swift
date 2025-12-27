//
//  Todo.swift
//  2square
//
//  Created by Dawid Stępień on 07/12/2025.
//

import Foundation

struct Todo: Identifiable, Codable {
    let id: UUID
    var title: String
    var isCompleted: Bool
    var dueDate: Date
}
