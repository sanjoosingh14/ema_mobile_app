//
//  ProductCache.swift
//  Handles product caching
//

import Foundation

class ProductCache {
    static let shared = ProductCache()
    private let defaults = UserDefaults.standard
    private let productsKey = "cached_products"
    private let timestampKey = "products_timestamp"
    
    func saveProducts(_ products: [Product]) throws {
        let encoder = JSONEncoder()
        let data = try encoder.encode(products)
        defaults.set(data, forKey: productsKey)
        defaults.set(Date(), forKey: timestampKey)
    }
    
    func loadProducts() -> [Product]? {
        guard let data = defaults.data(forKey: productsKey) else { return nil }
        
        // Check if cache is expired
        if let timestamp = defaults.object(forKey: timestampKey) as? Date {
            let cacheExpiration = AppConstants.cacheDurationInHours * 3600
            if Date().timeIntervalSince(timestamp) > cacheExpiration {
                clearProducts()
                return nil
            }
        }
        
        let decoder = JSONDecoder()
        return try? decoder.decode([Product].self, from: data)
    }
    
    func clearProducts() {
        defaults.removeObject(forKey: productsKey)
        defaults.removeObject(forKey: timestampKey)
    }
}
