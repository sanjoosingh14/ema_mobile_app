//
//  CartStorage.swift
//  Handles local cart persistence
//

import Foundation

class CartStorage {
    static let shared = CartStorage()
    private let defaults = UserDefaults.standard
    private let cartKey = "saved_cart"
    
    func saveCart(_ cart: Cart) throws {
        let encoder = JSONEncoder()
        let data = try encoder.encode(cart)
        defaults.set(data, forKey: cartKey)
    }
    
    func loadCart() -> Cart? {
        guard let data = defaults.data(forKey: cartKey) else { return nil }
        let decoder = JSONDecoder()
        return try? decoder.decode(Cart.self, from: data)
    }
    
    func clearCart() {
        defaults.removeObject(forKey: cartKey)
    }
}
