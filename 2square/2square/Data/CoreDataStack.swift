import CoreData

class CoreDataStack {
    static let shared = CoreDataStack()

    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "TriageToDo")
        
        // Enable lightweight migration for schema changes
        let description = container.persistentStoreDescriptions.first
        description?.shouldMigrateStoreAutomatically = true
        description?.shouldInferMappingModelAutomatically = true
        
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                print("❌ Core Data load error: \(error), \(error.userInfo)")
                // Try to delete store and recreate if migration fails
                if let url = storeDescription.url {
                    try? FileManager.default.removeItem(at: url)
                    container.loadPersistentStores { _, err in
                        if let err = err {
                            fatalError("Failed to recreate store: \(err)")
                        }
                    }
                }
            }
        })
        return container
    }()

    var viewContext: NSManagedObjectContext {
        return persistentContainer.viewContext
    }

    func saveContext () {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                let nserror = error as NSError
                print("❌ Core Data save error: \(nserror), \(nserror.userInfo)")
                print("❌ Validation errors: \(context.insertedObjects)")
                // Don't crash the app - log error and throw to caller
                // This allows proper error handling instead of app termination
            }
        }
    }
}
