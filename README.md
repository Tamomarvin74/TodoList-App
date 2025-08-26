 # 🚀 TodoList-App
This is a straightforward iOS To-Do List app crafted with SwiftUI and Core Data. It’s built to showcase the essential **CRUD** (Create, Read, Update, Delete) operations using Apple’s Core Data framework for keeping your data safe and sound.  

### Features  
**Create:** Add new to-do items quickly with a simple text field.  

**Read:** Check out all your saved tasks in a scrollable list that updates automatically in real-time.  

**Update:** Just tap on an existing task to bring up an edit view where you can tweak its title and add a description.  

**Delete:** Get rid of tasks easily by swiping left on them in the list.  

**Data Persistence:** All your tasks are stored locally on your device, so they’ll stick around even if you close the app.  

## Technologies Used  
**SwiftUI:** For building the user interface in a clear and declarative manner.  

**Core Data:** For managing the app’s model layer and saving data to a local SQLite database.  

**Swift:** The main programming language powering this app.  

### How to Run the Project
**Clone the Repository:**  

**git clone** https://github.com/your-username/your-repo-name.git  

### Open in Xcode:  
Head to the project directory and open the .xcodeproj file in Xcode.

### Run the App:  
Choose a simulator or a connected device, then hit the Run button (the play icon) in the top-left corner of Xcode.

### File Structure  
**TodoListApp.swift:** The starting point of the application, responsible for setting up the Core Data environment.  

**DataController.swift:** Manages the Core Data stack, including the NSPersistentContainer.   

**ContentView.swift:** The main view of the app, featuring the list, the "add" functionality, and navigation to the edit view. It takes care of the Create, Read, and Delete operations.  

**EditTaskView.swift:** A dedicated view for editing and updating an existing task’s title and description.  

**TodoList.xcdatamodeld:** The visual data model file where the TaskItem entity and its attributes (title, timestamp, taskDescription) are defined.

### Future Enhancements
Adding a checkbox to mark tasks as completed.

Implementing task priorities.

Adding search functionality to filter tasks.

Providing an option to sort tasks.
