//
//  AuthManager.swift
//  BuyShoes
//

import Foundation
import SwiftUI
internal import Combine

@MainActor
class AuthManager: ObservableObject {
    @Published var isLoggedIn = false
    @Published var currentUser: User?
    @Published var showAlert = false
    @Published var alertMessage = ""
    
    // Простая "база данных" пользователей (вместо SQLite пока)
    private var users: [User] = []
    
    func register(email: String, password: String) -> Bool {
        guard !email.isEmpty, !password.isEmpty else {
            alertMessage = "Заполните все поля"
            showAlert = true
            return false
        }
        
        if users.contains(where: { $0.email == email }) {
            alertMessage = "Пользователь уже существует"
            showAlert = true
            return false
        }
        
        let newUser = User(email: email, password: password)
        users.append(newUser)
        alertMessage = "Регистрация успешна! Войдите"
        showAlert = true
        return true
    }
    
    func login(email: String, password: String) -> Bool {
        if let user = users.first(where: { $0.email == email && $0.password == password }) {
            currentUser = user
            isLoggedIn = true
            return true
        } else {
            alertMessage = "Неверный email или пароль"
            showAlert = true
            return false
        }
    }
    
    func logout() {
        isLoggedIn = false
        currentUser = nil
    }
}
