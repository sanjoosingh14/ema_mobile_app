//
//  ProductListView.swift
//  Screen for browsing all products
//

import SwiftUI

struct ProductListView: View {
    @StateObject private var viewModel: ProductViewModel
    @EnvironmentObject var cartViewModel: CartViewModel
    @EnvironmentObject var networkMonitor: NetworkMonitor
    @Environment(\.dismiss) var dismiss
    
    init() {
        let networkMonitor = NetworkMonitor()
        let repository = ProductRepository(networkMonitor: networkMonitor)
        _viewModel = StateObject(wrappedValue: ProductViewModel(repository: repository))
    }
    
    var body: some View {
        ZStack {
            if viewModel.isLoading {
                ProgressView()
            } else if viewModel.filteredProducts.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 48))
                        .foregroundColor(.gray)
                    Text("No products found")
                        .font(.headline)
                }
            } else {
                ScrollView {
                    VStack(spacing: 16) {
                        // Search Bar
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.gray)
                            TextField("Search products...", text: $viewModel.searchQuery)
                        }
                        .padding(10)
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                        .padding()
                        
                        // Products Grid
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                            ForEach(viewModel.filteredProducts) { product in
                                NavigationLink(destination: ProductDetailView(productId: product.id)) {
                                    ProductCardView(product: product)
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
        }
        .navigationTitle("All Products")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(false)
        .task {
            if viewModel.products.isEmpty {
                await viewModel.fetchProducts()
            }
        }
    }
}

#Preview {
    NavigationStack {
        ProductListView()
            .environmentObject(CartViewModel(repository: CartRepository()))
            .environmentObject(NetworkMonitor())
    }
}
