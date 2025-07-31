// LoginView.swift
import SwiftUI

struct LoginView: View {
  @State private var email = ""
  @State private var password = ""
  // We will add @EnvironmentObject var viewModel: AuthViewModel later

  var body: some View {
    NavigationStack {
      ZStack {
        Color.black.ignoresSafeArea()

        VStack(spacing: 24) {
          Spacer()
          // Header
          VStack(spacing: 8) {
            Text("Welcome Back! 👋")
              .font(.largeTitle)
              .fontWeight(.bold)
            Text("Glad to see you again!")
              .font(.headline)
              .foregroundColor(.gray)
          }
          .foregroundColor(.white)

          // Form Fields
          VStack(spacing: 20) {
            AuthTextField(placeholder: "Enter your email", text: $email)
            AuthTextField(
              placeholder: "Enter your password",
              text: $password,
              isSecure: true
            )
          }

          // Login Button
          Button(action: {
            // TODO: Add Firebase login logic here
            print("Login tapped")
          }) {
            Text("Login")
              .font(.headline)
              .fontWeight(.semibold)
              .foregroundColor(.white)
              .frame(maxWidth: .infinity)
              .padding()
              .background(
                LinearGradient(
                  colors: [
                    Color.purple.opacity(0.8), Color.purple.opacity(0.6),
                  ],
                  startPoint: .leading,
                  endPoint: .trailing
                )
              )
              .cornerRadius(12)
          }
          .padding(.top, 10)

          Spacer()
          Spacer()

          // Sign Up Navigation
          NavigationLink {
            SignUpView()
              .navigationBarBackButtonHidden(true)
          } label: {
            HStack(spacing: 4) {
              Text("Don't have an account?")
                .foregroundColor(.gray)
              Text("Sign Up")
                .foregroundColor(.purple)
                .fontWeight(.bold)
            }
          }
        }
        .padding(.horizontal, 24)
      }
    }
  }
}

#Preview {
  LoginView()
}
