//import SwiftData
//import Foundation
//
//@Model
//class TodoItem {
//  var id: String
//  var title: String
//  var taskDescription: String
//  var priority: String
//  var isCompleted: Bool
//  var dueDate: Date
//  var isToday: Bool
//  var isTomorrow: Bool
//
//  init(
//    title: String,
//    taskDescription: String = "",
//    priority: String = "Medium", 
//    dueDate: Date,
//    isToday: Bool = false,
//    isTomorrow: Bool = false
//  ) {
//    self.id = UUID().uuidString
//    self.title = title
//    self.taskDescription = taskDescription
//    self.priority = priority
//    self.isCompleted = false
//    self.dueDate = dueDate
//    self.isToday = isToday
//    self.isTomorrow = isTomorrow
//  }
//}
// TodoItem.swift
import Foundation
import FirebaseFirestoreSwift // You will add this package later

// We remove the @Model macro
struct TodoItem: Identifiable, Codable {
  @DocumentID var id: String? // This will be the ID from Firestore
  var userId: String // To link the task to a user
  var title: String
  var taskDescription: String
  var priority: String
  var isCompleted: Bool
  var dueDate: Date

  // We no longer need isToday and isTomorrow, we can calculate them
  var isToday: Bool {
    Calendar.current.isDateInToday(dueDate)
  }

  var isTomorrow: Bool {
    Calendar.current.isDateInTomorrow(dueDate)
  }
}
