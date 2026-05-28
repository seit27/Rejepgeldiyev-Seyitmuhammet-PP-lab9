//
//  Models.swift
//  BuyShoes
//

import Foundation
import SwiftUI

// MARK: - User Model
struct User: Identifiable {
    let id = UUID()
    let email: String
    let password: String
}

// MARK: - Product Model
struct Product: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
    let brand: String
    let imageName: String
}

// MARK: - Cart Item Model
struct CartItem: Identifiable {
    let id = UUID()
    let product: Product
    var quantity: Int
}

// MARK: - Sample Data
extension Product {
    static let sampleProducts = [
        Product(name: "Nike Air Max 90", price: 129.99, brand: "Nike", imageName: "airmax"),
        Product(name: "Nike Dunk Low", price: 115.99, brand: "Nike", imageName: "dunk"),
        Product(name: "Nike Air Force 1", price: 110.00, brand: "Nike", imageName: "af1"),
        Product(name: "Nike Zoom Vomero 5", price: 159.99, brand: "Nike", imageName: "vomero")
    ]
}
