//
//  ProductRepository.swift
//  Repository pattern for product data access
//

import Foundation

protocol IProductRepository {
    func getProducts() async throws -> [Product]
    func getProductById(_ id: String) async throws -> Product
    func searchProducts(_ query: String) async throws -> [Product]
}

class ProductRepository: IProductRepository {
    private let apiClient = APIClient.shared
    private let cache = ProductCache.shared
    private let networkMonitor: NetworkMonitor
    
    init(networkMonitor: NetworkMonitor) {
        self.networkMonitor = networkMonitor
    }
    
    func getProducts() async throws -> [Product] {
        if networkMonitor.isConnected {
            do {
                let response: ProductResponse = try await apiClient.get("/products")
                try cache.saveProducts(response.data)
                return response.data
            } catch {
                // Fallback to cache on error
                if let cached = cache.loadProducts() {
                    return cached
                }
                throw error
            }
        } else {
            // Offline: use cache
            if let cached = cache.loadProducts() {
                return cached
            }
            throw NetworkError.unknown(NSError(domain: "Offline", code: -1, userInfo: nil))
        }
    }
    
    func getProductById(_ id: String) async throws -> Product {
        if networkMonitor.isConnected {
            let response: ProductDetailResponse = try await apiClient.get("/products/\(id)")
            return response.data
        } else {
            // Try to find in cache
            if let products = cache.loadProducts(),
               let product = products.first(where: { $0.id == id }) {
                return product
            }
            throw NetworkError.unknown(NSError(domain: "Offline", code: -1, userInfo: nil))
        }
    }
    
    func searchProducts(_ query: String) async throws -> [Product] {
        if networkMonitor.isConnected {
            let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            let response: ProductResponse = try await apiClient.get("/products/search?q=\(encodedQuery)")
            return response.data
        } else {
            // Local search in cache
            if let products = cache.loadProducts() {
                return products.filter { product in
                    product.name.localizedCaseInsensitiveContains(query) ||
                    product.category.localizedCaseInsensitiveContains(query) ||
                    product.tags.contains { $0.localizedCaseInsensitiveContains(query) }
                }
            }
            return []
        }
    }
}
