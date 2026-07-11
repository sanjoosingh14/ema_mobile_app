//
//  ProductModel.swift
//  Product data model
//

import Foundation

struct Product: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let description: String
    let price: Double
    let originalPrice: Double
    let imageUrl: String
    let category: String
    let rating: Double
    let reviewCount: Int
    let stockQuantity: Int
    var isFavorite: Bool = false
    let tags: [String]
    
    var discount: Int {
        guard originalPrice > 0 else { return 0 }
        return Int(((originalPrice - price) / originalPrice) * 100)
    }
    
    enum CodingKeys: String, CodingKey {
        case id, name, description, price, originalPrice, imageUrl, category
        case rating, reviewCount, stockQuantity, isFavorite, tags
    }
}

struct ProductResponse: Codable {
    let data: [Product]
}

struct ProductDetailResponse: Codable {
    let data: Product
}
