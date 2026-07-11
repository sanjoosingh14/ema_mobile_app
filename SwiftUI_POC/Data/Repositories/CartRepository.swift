//
//  CartRepository.swift
//  Repository pattern for cart operations
//

import Foundation

protocol ICartRepository {
    func getCart() -> Cart?
    func addToCart(_ product: Product, quantity: Int) throws
    func removeFromCart(_ id: String) throws
    func updateQuantity(_ id: String, quantity: Int) throws
    func clearCart() throws
}

class CartRepository: ICartRepository {
    private let storage = CartStorage.shared
    
    func getCart() -> Cart? {
        return storage.loadCart()
    }
    
    func addToCart(_ product: Product, quantity: Int) throws {
        var cart = storage.loadCart() ?? Cart()
        cart.addItem(product, quantity: quantity)
        try storage.saveCart(cart)
    }
    
    func removeFromCart(_ id: String) throws {
        guard var cart = storage.loadCart() else { return }
        cart.removeItem(id)
        try storage.saveCart(cart)
    }
    
    func updateQuantity(_ id: String, quantity: Int) throws {
        guard var cart = storage.loadCart(),
              let index = cart.items.firstIndex(where: { $0.id == id }) else {
            return
        }
        cart.items[index].updateQuantity(quantity)
        try storage.saveCart(cart)
    }
    
    func clearCart() throws {
        var cart = Cart()
        try storage.saveCart(cart)
    }
}
