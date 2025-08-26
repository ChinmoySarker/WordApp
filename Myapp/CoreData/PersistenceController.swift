//
//  Persistence.swift
//  Myapp
//
//  Created by Dey 2 on 30/7/25.
//

import Foundation
import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    // ✅ Add this block for SwiftUI Previews
    static var preview: PersistenceController = {
        let controller = PersistenceController(inMemory: true)
        let viewContext = controller.container.viewContext

        // Add some sample data for preview
        for i in 0..<3 {
            let task = Task(context: viewContext)
            task.title = "Preview Task \(i + 1)"
            task.category = ["Home", "Work", "Personal"].randomElement()
            task.timestamp = Date()
        }

        do {
            try viewContext.save()
        } catch {
            let nsError = error as NSError
            fatalError("Unresolved preview error: \(nsError), \(nsError.userInfo)")
        }

        return controller
    }()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "Model")

        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores { storeDescription, error in
            if let error = error as NSError? {
                fatalError("Unresolved error: \(error), \(error.userInfo)")
            }
        }

        container.viewContext.automaticallyMergesChangesFromParent = true
    }
}

