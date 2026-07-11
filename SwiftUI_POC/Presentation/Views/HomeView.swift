//
//  HomeView.swift
//  Home screen showing featured products
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @StateObject private var viewModel: ProductViewModel
    @EnvironmentObject var cartViewModel: CartViewModel
    @EnvironmentObject var networkMonitor: NetworkMonitor
    
    init() {
        let networkMonitor = NetworkMonitor()
        let repository = ProductRepository(networkMonitor: networkMonitor)
        _viewModel = StateObject(wrappedValue: ProductViewModel(repository: repository))
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                if viewModel.isLoading {
                    ProgressView()
                } else if let error = viewModel.errorMessage {
                    VStack(spacing: 16) {
                        Image(systemName: "exclamationmark.circle")
                            .font(.system(size: 48))
                            .foregroundColor(.red)
                        Text(error)
                            .multilineTextAlignment(.center)
                        Button(action: {
                            Task {
                                await viewModel.fetchProducts()
                            }
                        }) {
                            Text("Retry")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                    }
                    .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            // Header
                            HStack {
                                VStack(alignment: .leading) {
                                    Text("YCompany")
                                        .font(.title)
                                        .fontWeight(.bold)
                                    Text("eCommerce")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                NavigationLink(destination: CartView()) {
                                    ZStack(alignment: .topTrailing) {
                                        Image(systemName: "cart")
                                            .font(.system(size: 20))
                                        if cartViewModel.itemCount > 0 {
                                            Text("\(cartViewModel.itemCount)")
                                                .font(.caption2)
                                                .fontWeight(.bold)
                                                .foregroundColor(.white)
                                                .background(Color.red)
                                                .clipShape(Circle())
                                                .offset(x: 8, y: -8)
                                        }
                                    }
                                }
                            }
                            .padding()
                            
                            // Products Grid
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                                ForEach(viewModel.products.prefix(6)) { product in
                                    NavigationLink(destination: ProductDetailView(productId: product.id)) {
                                        ProductCardView(product: product)
                                    }
                                }
                            }
                            .padding()
                            
                            // View All Button
                            NavigationLink(destination: ProductListView()) {
                                Text("View All Products")
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                                    .padding()
                            }
                        }
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Home")
                        .fontWeight(.bold)
                }
            }
            .task {
                if viewModel.products.isEmpty {
                    await viewModel.fetchProducts()
                }
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AppCoordinator())
        .environmentObject(CartViewModel(repository: CartRepository()))
        .environmentObject(NetworkMonitor())
}
