//
//  BrainDumpRepository.swift
//  2square
//
//  Created by UX Designer Agent on 31/12/2024.
//

import Foundation
import CoreData
import OSLog

struct BrainDump: Identifiable, Hashable {
    static func == (lhs: BrainDump, rhs: BrainDump) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    let id: UUID
    var content: String
    let inputType: BrainDumpInputType
    let duration: TimeInterval?
    let createdAt: Date
    var updatedAt: Date?
    let userId: String
    var extractedTasksCount: Int
    
    // AI-generated fields
    var aiSummary: String?
    var aiExtractedTasks: [AIExtractedTask]?
    var aiProcessedAt: Date?

    enum BrainDumpInputType: String {
        case voice
        case text
    }
    
    // Check if content is long enough for summary
    var shouldShowSummary: Bool {
        content.count > 200 && aiSummary != nil
    }
    
    // Check if AI processing is needed
    var needsAIProcessing: Bool {
        aiProcessedAt == nil && content.count > 50
    }
}

// AI-extracted task with priority
struct AIExtractedTask: Codable, Identifiable {
    let id: UUID
    let title: String
    let priority: Int // 1-4 scale (1 = highest potential)
    let rationale: String?
    
    init(id: UUID = UUID(), title: String, priority: Int, rationale: String? = nil) {
        self.id = id
        self.title = title
        self.priority = min(4, max(1, priority))
        self.rationale = rationale
    }
}

class BrainDumpRepository {
    private let viewContext: NSManagedObjectContext
    private let logger = Logger(subsystem: "com.2square.app", category: "BrainDumpRepository")
    private enum Placeholder {
        static let summary = ""
        static let extractedTasks = "[]"
        static let processedAt = Date(timeIntervalSince1970: 0)
    }

    init(viewContext: NSManagedObjectContext = CoreDataStack.shared.viewContext) {
        self.viewContext = viewContext
    }

    // MARK: - Create

    func saveBrainDump(
        content: String,
        inputType: BrainDump.BrainDumpInputType,
        duration: TimeInterval?,
        userId: String
    ) async throws -> BrainDump {
        return try await viewContext.perform { [self] in
            logger.debug("Creating BrainDumpEntity (content length: \(content.count), inputType: \(inputType.rawValue), duration: \(duration ?? 0), userId: \(userId))")
            
            let entity = BrainDumpEntity(context: self.viewContext)
            entity.id = UUID()
            entity.content = content
            entity.input_type = inputType.rawValue
            entity.duration = duration ?? 0
            entity.created_at = Date()
            entity.updated_at = Date()
            entity.user_id = userId
            entity.extracted_tasks_count = 0
            entity.ai_summary = Placeholder.summary
            entity.ai_extracted_tasks = Placeholder.extractedTasks
            entity.ai_processed_at = Placeholder.processedAt
            
            logger.debug("BrainDumpEntity populated, attempting Core Data save")

            do {
                try self.viewContext.save()
                logger.info("BrainDumpEntity saved successfully (id: \(String(describing: entity.id)))")
            } catch let error as NSError {
                logger.error("BrainDump Core Data save failed. Domain: \(error.domain, privacy: .public) code: \(error.code). UserInfo: \(String(describing: error.userInfo), privacy: .public)")
                
                // Print detailed validation errors
                if let detailedErrors = error.userInfo[NSDetailedErrorsKey] as? [NSError] {
                    for (index, detailedError) in detailedErrors.enumerated() {
                        logger.error("BrainDump detailed error #\(index): \(detailedError, privacy: .public) userInfo: \(String(describing: detailedError.userInfo), privacy: .public)")
                    }
                }
                
                // Print validation error key if present
                if let validationKey = error.userInfo[NSValidationKeyErrorKey] {
                    logger.error("BrainDump validation key: \(String(describing: validationKey), privacy: .public)")
                }
                if let validationObject = error.userInfo[NSValidationObjectErrorKey] {
                    logger.error("BrainDump validation object: \(String(describing: validationObject), privacy: .public)")
                }
                
                throw error
            }

            return self.entityToBrainDump(entity)
        }
    }

    // MARK: - Read

    func fetchAllBrainDumps(for userId: String) async throws -> [BrainDump] {
        return try await viewContext.perform {
            let request: NSFetchRequest<BrainDumpEntity> = BrainDumpEntity.fetchRequest()
            request.predicate = NSPredicate(format: "user_id == %@", userId)
            request.sortDescriptors = [NSSortDescriptor(key: "created_at", ascending: false)]

            let entities = try self.viewContext.fetch(request)
            return entities.map { self.entityToBrainDump($0) }
        }
    }

    func fetchBrainDump(id: UUID) async throws -> BrainDump? {
        return try await viewContext.perform {
            let request: NSFetchRequest<BrainDumpEntity> = BrainDumpEntity.fetchRequest()
            request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
            request.fetchLimit = 1

            guard let entity = try self.viewContext.fetch(request).first else {
                return nil
            }

            return self.entityToBrainDump(entity)
        }
    }
    
    // MARK: - Helper
    
    private func entityToBrainDump(_ entity: BrainDumpEntity) -> BrainDump {
        var extractedTasks: [AIExtractedTask]? = nil
        if let tasksJson = entity.ai_extracted_tasks,
           tasksJson != Placeholder.extractedTasks,
           let data = tasksJson.data(using: .utf8) {
            extractedTasks = try? JSONDecoder().decode([AIExtractedTask].self, from: data)
        }

        let summary = (entity.ai_summary == Placeholder.summary ? nil : entity.ai_summary)
        let processedAt = (entity.ai_processed_at == Placeholder.processedAt ? nil : entity.ai_processed_at)
        
        return BrainDump(
            id: entity.id!,
            content: entity.content!,
            inputType: BrainDump.BrainDumpInputType(rawValue: entity.input_type!)!,
            duration: entity.duration == 0 ? nil : entity.duration,
            createdAt: entity.created_at!,
            updatedAt: entity.updated_at,
            userId: entity.user_id!,
            extractedTasksCount: Int(entity.extracted_tasks_count),
            aiSummary: summary,
            aiExtractedTasks: extractedTasks,
            aiProcessedAt: processedAt
        )
    }

    // MARK: - Update

    func updateBrainDump(id: UUID, content: String) async throws -> BrainDump {
        return try await viewContext.perform {
            let request: NSFetchRequest<BrainDumpEntity> = BrainDumpEntity.fetchRequest()
            request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
            request.fetchLimit = 1

            guard let entity = try self.viewContext.fetch(request).first else {
                throw NSError(domain: "BrainDumpRepository", code: 404, userInfo: [NSLocalizedDescriptionKey: "Brain dump not found"])
            }

            entity.content = content
            entity.updated_at = Date()

            try self.viewContext.save()

            return self.entityToBrainDump(entity)
        }
    }

    func updateExtractedTasksCount(id: UUID, count: Int) async throws {
        try await viewContext.perform {
            let request: NSFetchRequest<BrainDumpEntity> = BrainDumpEntity.fetchRequest()
            request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
            request.fetchLimit = 1

            guard let entity = try self.viewContext.fetch(request).first else {
                throw NSError(domain: "BrainDumpRepository", code: 404, userInfo: [NSLocalizedDescriptionKey: "Brain dump not found"])
            }

            entity.extracted_tasks_count = Int16(count)
            try self.viewContext.save()
        }
    }
    
    func updateAIResults(id: UUID, summary: String?, extractedTasks: [AIExtractedTask]?) async throws -> BrainDump {
        return try await viewContext.perform {
            let request: NSFetchRequest<BrainDumpEntity> = BrainDumpEntity.fetchRequest()
            request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
            request.fetchLimit = 1

            guard let entity = try self.viewContext.fetch(request).first else {
                throw NSError(domain: "BrainDumpRepository", code: 404, userInfo: [NSLocalizedDescriptionKey: "Brain dump not found"])
            }

            entity.ai_summary = summary ?? Placeholder.summary
            entity.ai_processed_at = Date()
            entity.extracted_tasks_count = Int16(extractedTasks?.count ?? 0)
            
            if let tasks = extractedTasks {
                let encoder = JSONEncoder()
                if let data = try? encoder.encode(tasks) {
                    entity.ai_extracted_tasks = String(data: data, encoding: .utf8)
                }
            } else {
                entity.ai_extracted_tasks = Placeholder.extractedTasks
            }

            try self.viewContext.save()
            return self.entityToBrainDump(entity)
        }
    }

    // MARK: - Delete

    func deleteBrainDump(id: UUID) async throws {
        try await viewContext.perform {
            let request: NSFetchRequest<BrainDumpEntity> = BrainDumpEntity.fetchRequest()
            request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
            request.fetchLimit = 1

            guard let entity = try self.viewContext.fetch(request).first else {
                throw NSError(domain: "BrainDumpRepository", code: 404, userInfo: [NSLocalizedDescriptionKey: "Brain dump not found"])
            }

            self.viewContext.delete(entity)
            try self.viewContext.save()
        }
    }
}
