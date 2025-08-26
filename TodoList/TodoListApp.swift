//
//  TodoListApp.swift
//  TodoList
//
//  Created by Tamo Marvin Achiri   on 8/25/25.
//

import SwiftUI

@main
struct TodoListApp: App {
    @StateObject private var dataController = DataController()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, dataController.container.viewContext)
         }
    }
}
