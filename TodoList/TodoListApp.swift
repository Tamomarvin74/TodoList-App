//
//  TodoListApp.swift
//  TodoList
//
//  Created by Tamo Marvin Achiri   on 8/25/25.
//

import SwiftUI

@main
struct TodoListApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
