//
//  CartItemModel.swift
//  Shopping cart item model
//

import Foundation

struct CartItem: Identifiable, Codable {
    let id: String
    let product: Product
    var quantity: Int
    
    var totalPrice: Double {
        product.price * Double(quantity)
    }
    
    mutating func updateQuantity(_ newQuantity: Int) {
        if newQuantity > 0 && newQuantity <= product.stockQuantity {
            self.quantity = newQuantity
        }
    }
}

struct Cart: Codable {
    var items: [CartItem] = []
    
    var subtotal: Double {
        items.reduce(0) { $0 + $1.totalPrice }
    }
    
    var tax: Double {
        subtotal * 0.10 // 10% tax
    }
    
    var total: Double {
        subtotal + tax
    }
    
    mutating func addItem(_ product: Product, quantity: Int = 1) {
        if let index = items.firstIndex(where: { $0.id == product.id }) {
            items[index].quantity += quantity
        } else {
            items.append(CartItem(id: product.id, product: product, quantity: quantity))
        }
    }
    
    mutating func removeItem(_ id: String) {
        items.removeAll { $0.id == id }
    }
    
    mutating func clear() {
        items.removeAll()
    }
}
