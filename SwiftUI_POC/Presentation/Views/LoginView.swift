//
//  LoginView.swift
//  User authentication view
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var errorMessage = ""
    @State private var isLoading = false
    
    private var isFormValid: Bool {
        !email.isEmpty && !password.isEmpty &&
        email.contains("@") && password.count >= 6
    }
    
    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 8) {
                Image(systemName: "bag.fill")
                    .font(.system(size: 64))
                    .foregroundColor(.blue)
                
                Text("YCompany")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("eCommerce")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding(.vertical, 32)
            
            VStack(spacing: 16) {
                // Email Field
                VStack(alignment: .leading, spacing: 8) {
                    Text("Email")
                        .fontWeight(.semibold)
                    
                    HStack {
                        Image(systemName: "envelope")
                            .foregroundColor(.gray)
                        TextField("Enter your email", text: $email)
                            .textContentType(.emailAddress)
                            .keyboardType(.emailAddress)
                    }
                    .padding(12)
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                }
                
                // Password Field
                VStack(alignment: .leading, spacing: 8) {
                    Text("Password")
                        .fontWeight(.semibold)
                    
                    HStack {
                        Image(systemName: "lock")
                            .foregroundColor(.gray)
                        
                        if showPassword {
                            TextField("Enter your password", text: $password)
                        } else {
                            SecureField("Enter your password", text: $password)
                        }
                        
                        Button(action: { showPassword.toggle() }) {
                            Image(systemName: showPassword ? "eye.slash" : "eye")
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(12)
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                }
                
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .font(.caption)
                        .foregroundColor(.red)
                }
            }
            
            VStack(spacing: 12) {
                // Login Button
                Button(action: handleLogin) {
                    if isLoading {
                        ProgressView()
                            .tint(.white)
                    } else {
                        Text("Login")
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(12)
                .background(isFormValid && !isLoading ? Color.blue : Color.gray)
                .foregroundColor(.white)
                .cornerRadius(8)
                .disabled(!isFormValid || isLoading)
                
                // Guest Checkout
                Button(action: { coordinator.isLoggedIn = true }) {
                    Text("Continue as Guest")
                        .frame(maxWidth: .infinity)
                        .padding(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.blue, lineWidth: 2)
                        )
                }
                .foregroundColor(.blue)
            }
            
            Spacer()
        }
        .padding(24)
    }
    
    private func handleLogin() {
        isLoading = true
        errorMessage = ""
        
        // Simulate login
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            isLoading = false
            if email == "demo@example.com" && password == "password" {
                coordinator.isLoggedIn = true
            } else {
                errorMessage = "Invalid credentials"
            }
        }
    }
}

#Preview {
    LoginView()
        .environmentObject(AppCoordinator())
}
