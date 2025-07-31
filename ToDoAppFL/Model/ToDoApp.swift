//import SwiftUI
//import SwiftData
//
//@main
//struct ToDoAppFLApp: App {
//    @AppStorage("isDarkMode") var isDarkMode: Bool = false
//    var body: some Scene {
//        WindowGroup {
//            HomeView()
//                .preferredColorScheme(isDarkMode ? .dark : .light)
//        }
//        .modelContainer(for: TodoItem.self)
//        
//    }
//}

import SwiftUI
import Firebase // You will add this package later

@main
struct ToDoAppFLApp: App {
  @AppStorage("isDarkMode") var isDarkMode: Bool = false

  init() {
    // TODO: Add FirebaseApp.configure() here
  }

  var body: some Scene {
    WindowGroup {
      // HERE IS THE CHANGE:
      // Instead of LoginView(), we now use our new ContentView.
      // ContentView will decide which view to show.
      ContentView()
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
  }
}
