// SignUpView.swift
import SwiftUI

struct SignUpView: View {
  @State private var email = ""
  @State private var password = ""
  @State private var fullName = "" // Optional: if you want a name
  @Environment(\.dismiss) private var dismiss
  // We will add @EnvironmentObject var viewModel: AuthViewModel later

  var body: some View {
    ZStack {
      Color.black.ignoresSafeArea()

      VStack(spacing: 24) {
        Spacer()
        // Header
        VStack(spacing: 8) {
          Text("Create Account 🚀")
            .font(.largeTitle)
            .fontWeight(.bold)
          Text("Let's get you started!")
            .font(.headline)
            .foregroundColor(.gray)
        }
        .foregroundColor(.white)

        // Form Fields
        VStack(spacing: 20) {
          AuthTextField(placeholder: "Enter your full name", text: $fullName)
          AuthTextField(placeholder: "Enter your email", text: $email)
          AuthTextField(
            placeholder: "Enter your password",
            text: $password,
            isSecure: true
          )
        }

        // Sign Up Button
        Button(action: {
          // TODO: Add Firebase sign up logic here
          print("Sign up tapped")
        }) {
          Text("Sign Up")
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

        // Sign In Navigation
        Button {
          dismiss()
        } label: {
          HStack(spacing: 4) {
            Text("Already have an account?")
              .foregroundColor(.gray)
            Text("Login")
              .foregroundColor(.purple)
              .fontWeight(.bold)
          }
        }
      }
      .padding(.horizontal, 24)
    }
  }
}

#Preview {
  SignUpView()
}
