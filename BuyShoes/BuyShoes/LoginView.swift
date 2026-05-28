//
//  LoginView.swift
//  BuyShoes
//

import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var isRegistering = false
    @EnvironmentObject var authManager: AuthManager
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Logo
                VStack(spacing: 8) {
                    Image(systemName: "shoe")
                        .font(.system(size: 70))
                        .foregroundColor(.blue)
                    Text("Buy Shoes")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text("Купить оригинальные Nike")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.top, 60)
                
                Spacer()
                
                // Form
                VStack(spacing: 16) {
                    TextField("Email", text: $email)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .autocapitalization(.none)
                        .keyboardType(.emailAddress)
                    
                    SecureField("Пароль", text: $password)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                .padding(.horizontal, 32)
                
                // Buttons
                VStack(spacing: 12) {
                    Button(action: {
                        _ = authManager.login(email: email, password: password)
                    }) {
                        Text("Войти")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    
                    Button(action: {
                        isRegistering = true
                    }) {
                        Text("Зарегистрироваться")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.gray.opacity(0.2))
                            .foregroundColor(.blue)
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal, 32)
                
                Spacer()
            }
            .alert(authManager.alertMessage, isPresented: $authManager.showAlert) {
                Button("OK") { }
            }
            .sheet(isPresented: $isRegistering) {
                RegisterView(isPresented: $isRegistering)
                    .environmentObject(authManager)
            }
        }
    }
}
struct RegisterView: View {
    @Binding var isPresented: Bool
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @EnvironmentObject var authManager: AuthManager
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Создание аккаунта") {
                    TextField("Email", text: $email)
                        .autocapitalization(.none)
                    SecureField("Пароль", text: $password)
                    SecureField("Подтвердите пароль", text: $confirmPassword)
                }
                
                Button("Зарегистрироваться") {
                    if password == confirmPassword {
                        _ = authManager.register(email: email, password: password)
                        if authManager.alertMessage.contains("успешна") {
                            isPresented = false
                        }
                    } else {
                        authManager.alertMessage = "Пароли не совпадают"
                        authManager.showAlert = true
                    }
                }
            }
            .navigationTitle("Регистрация")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") {
                        isPresented = false
                    }
                }
            }
        }
    }
}
