// ContentView.swift
import SwiftUI

struct ContentView: View {
  // We will create this AuthViewModel in our next step.
  // @StateObject creates and keeps alive our authentication manager.
  @StateObject private var viewModel = AuthViewModel()

  var body: some View {
    // This is the core of the "gatekeeper" logic.
    // It checks a property on our view model to see if a user is logged in.
    if viewModel.userSession != nil {
      // If the user IS logged in, show the main HomeView.
      HomeView()
        // We pass the viewModel down so HomeView can access user info or log out.
        .environmentObject(viewModel)
    } else {
      // If the user is NOT logged in, show the LoginView.
      LoginView()
        .environmentObject(viewModel)
    }
  }
}

#Preview {
  ContentView()
}
