//
//  TaskListView.swift
//  Myapp
//
//  Created by Dey 2 on 30/7/25.
//

import Foundation
import SwiftUI

struct TaskListView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var filterText: String = ""
    var fetchRequest: FetchRequest<Task>
      var tasks: FetchedResults<Task> { fetchRequest.wrappedValue }

      init(filter: String = "") {
          if filter.isEmpty {
              fetchRequest = FetchRequest<Task>(
                  sortDescriptors: [SortDescriptor(\.timestamp)],
                  animation: .default
              )
          } else {
              fetchRequest = FetchRequest<Task>(
                  sortDescriptors: [SortDescriptor(\.timestamp)],
                  predicate: NSPredicate(format: "title CONTAINS[cd] %@", filter),
                  animation: .default
              )
          }
      }
    
    var body: some View {
          NavigationView {
              VStack {
                  TextField("Search...", text: $filterText)
                      .textFieldStyle(RoundedBorderTextFieldStyle())
                      .padding(.horizontal)

                  List {
                      ForEach(tasks) { task in
                          VStack(alignment: .leading) {
                              Text(task.title ?? "Untitled")
                                  .font(.headline)
                              Text(task.category ?? "No Category")
                                  .font(.subheadline)
                                  .foregroundColor(.secondary)
                          }
                      }
                      .onDelete(perform: deleteItems)
                  }
                  .navigationTitle("My Tasks")
                  .toolbar {
                      ToolbarItem(placement: .navigationBarTrailing) {
                          Button(action: addTask) {
                              Label("Add Task", systemImage: "plus")
                          }
                      }
                  }
              }
          }
          .onChange(of: filterText) { oldValue, newValue in
              // Use oldValue and newValue if needed
              print("Filter changed from \(oldValue) to \(newValue)")
          } 
      }

      private func addTask() {
          withAnimation {
              let newTask = Task(context: viewContext)
              newTask.timestamp = Date()
              newTask.title = ["Buy groceries", "Walk the dog", "Work out","Games","Sprots"].randomElement()
              newTask.category = ["Home", "Personal", "Fitness","Entertainment","Thrill"].randomElement()

              saveContext()
          }
      }

      private func deleteItems(offsets: IndexSet) {
          withAnimation {
              offsets.map { tasks[$0] }.forEach(viewContext.delete)
              saveContext()
          }
      }

      private func saveContext() {
          do {
              try viewContext.save()
          } catch {
              print("Error saving context: \(error)")
          }
      }
  }

#Preview {
    TaskListView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}

