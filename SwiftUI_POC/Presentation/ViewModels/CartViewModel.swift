//
//  CartViewModel.swift
//  View model for cart operations
//

import Foundation

class CartViewModel: ObservableObject {
    @Published var cart: Cart = Cart()
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let repository: ICartRepository
    
    init(repository: ICartRepository) {
        self.repository = repository
        loadCart()
    }
    
    func loadCart() {
        cart = repository.getCart() ?? Cart()
    }
    
    @MainActor
    func addToCart(_ product: Product, quantity: Int = 1) {
        do {
            try repository.addToCart(product, quantity: quantity)
            loadCart()
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    @MainActor
    func removeFromCart(_ id: String) {
        do {
            try repository.removeFromCart(id)
            loadCart()
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    @MainActor
    func updateQuantity(_ id: String, quantity: Int) {
        do {
            try repository.updateQuantity(id, quantity: quantity)
            loadCart()
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    @MainActor
    func clearCart() {
        do {
            try repository.clearCart()
            loadCart()
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    var itemCount: Int {
        cart.items.count
    }
}
