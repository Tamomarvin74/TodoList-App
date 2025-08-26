//
//  ContentView.swift
//  TodoList
//
//  Created by Tamo Marvin Achiri on 8/25/25.
//

import SwiftUI
import CoreData

struct ContentView: View {
     
    @Environment(\.managedObjectContext) var moc
     
    @FetchRequest(sortDescriptors: [SortDescriptor(\.timestamp, order: .reverse)]) var tasks: FetchedResults<TaskItem>
    
    
    @State private var newTaskTitle = ""
    
 
   
    @State private var selectedTask: TaskItem? = nil
    
    
    @State private var isShowingEditSheet = false
    
    var body: some View {
        NavigationView {
            VStack {
                 HStack {
                    TextField("Enter new task", text: $newTaskTitle)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                      .padding(.leading)
                    
                    Button("Add") {
                        guard !newTaskTitle.isEmpty else { return }
                        let newTask = TaskItem(context: moc)
                        newTask.title = newTaskTitle
                        newTask.timestamp = Date()
                        
                        newTask.taskDescription = ""
                        
                        do {
                            try moc.save()
                            newTaskTitle = ""
                        } catch {
                            print("Error saving new task: \(error.localizedDescription)")
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.trailing)
                }
                
                 List {
                    ForEach(tasks, id: \.self) { task in
                       
                        Button {
                            self.selectedTask = task
                            self.isShowingEditSheet = true
                        } label: {
                            Text(task.title ?? "Untitled Task")
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .buttonStyle(.plain)
                    }
                    .onDelete { index in
                        
                    }
                }
                .navigationTitle("My-Do List")
                 
                .sheet(item: $selectedTask) { task in
                    EditTaskView(task: task)
                }
            }
        }
    }
 
    func deleteTask(offsets: IndexSet) {
        for index in offsets {
            let taskToDelete = tasks[index]
            moc.delete(taskToDelete)
        }
        
        do {
            try moc.save()
        } catch {
            print("Error deleting task: \(error.localizedDescription)")
        }
    }
}

 
 struct EditTaskView: View {
     @Environment(\.managedObjectContext) var moc
    
     @Environment(\.dismiss) var dismiss
    
     @State var task: TaskItem
    
     @State private var editedTitle: String
     @State private var editedDescription: String
    
    init(task: TaskItem) {
        self._task = State(initialValue: task)
        self._editedTitle = State(initialValue: task.title ?? "")
        
        self._editedDescription = State(initialValue:  task.taskDescription ?? "")
    }
    
    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 15) {
               Text("Title")
                    .font(.headline)
                TextField("Edit task title", text: $editedTitle)
                    .textFieldStyle(.roundedBorder)
                
                Text("Description")
                    .font(.headline)
                TextEditor(text:  $editedDescription)
                    .frame(height: 200)
                    .border(Color.gray, width:  1)
                
                 Button("Save Changes") {
                    updateTask()
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
            }
            .navigationTitle("Edit Task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
     func updateTask() {
         task.title = editedTitle
         task.taskDescription = editedDescription
        
         do {
            try moc.save()
        } catch {
            print("Error updating task: \(error.localizedDescription)")
        }
    }
}



#Preview{
    ContentView()
}
                      
