//
//  MyappApp.swift
//  Myapp
//
//  Created by Dey 2 on 29/7/25.
//

import SwiftUI
import SwiftData

@main
struct MyappApp: App {
    
    
    @StateObject private var gameData = GameData()
    //    var sharedModelContainer: ModelContainer = {
    //        let schema = Schema([
    //            Item.self,
    //        ])
    //        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
    //
    //        do {
    //            return try ModelContainer(for: schema, configurations: [modelConfiguration])
    //        } catch {
    //            fatalError("Could not create ModelContainer: \(error)")
    //        }
    //    }()
    //
    var body: some Scene {
        WindowGroup {
            //let persistenceController = PersistenceController.shared
            // ContentView()
            //ListenNowView()
            // GridUIView()
            // TaskListView().environment(\.managedObjectContext, persistenceController.container.viewContext)
            //  AnimationView()
            // RemoteImageView()
            // AgeView()
            SplashView().environmentObject(gameData)
           // LandingTabView()
        }
        //.modelContainer(sharedModelContainer)
    }
}
