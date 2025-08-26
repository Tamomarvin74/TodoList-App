//
//   DataController.swift
//  TodoList
//
//  Created by Tamo Marvin Achiri   on 8/25/25.
//
import CoreData
import Foundation

class DataController: ObservableObject{
    
    let container = NSPersistentContainer(name: "TodoList")
    
    init(){
        container.loadPersistentStores{ description , error in
            if let error = error{
                print("Core data failed to load:\(error.localizedDescription)")
            }
        }
    }
}
