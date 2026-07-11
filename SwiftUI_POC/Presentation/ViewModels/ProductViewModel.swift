//
//  ProductViewModel.swift
//  View model for product operations
//

import Foundation
import Combine

class ProductViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var filteredProducts: [Product] = []
    @Published var selectedProduct: Product?
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchQuery = ""
    @Published var selectedCategory = ""
    
    private let repository: IProductRepository
    private var cancellables = Set<AnyCancellable>()
    
    init(repository: IProductRepository) {
        self.repository = repository
        setupBindings()
    }
    
    private func setupBindings() {
        $searchQuery
            .debounce(for: .milliseconds(500), scheduler: DispatchQueue.main)
            .sink { [weak self] query in
                self?.performSearch(query)
            }
            .store(in: &cancellables)
        
        $selectedCategory
            .sink { [weak self] _ in
                self?.filterByCategory()
            }
            .store(in: &cancellables)
    }
    
    @MainActor
    func fetchProducts() async {
        isLoading = true
        errorMessage = nil
        
        do {
            products = try await repository.getProducts()
            filteredProducts = products
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    @MainActor
    func getProductById(_ id: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            selectedProduct = try await repository.getProductById(id)
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    @MainActor
    private func performSearch(_ query: String) {
        guard !query.isEmpty else {
            filteredProducts = products
            return
        }
        
        Task {
            isLoading = true
            do {
                filteredProducts = try await repository.searchProducts(query)
            } catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }
    
    private func filterByCategory() {
        if selectedCategory.isEmpty {
            filteredProducts = products
        } else {
            filteredProducts = products.filter { $0.category == selectedCategory }
        }
    }
}
