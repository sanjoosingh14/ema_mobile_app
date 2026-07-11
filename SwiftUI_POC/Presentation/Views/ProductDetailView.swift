//
//  ProductDetailView.swift
//  Detailed product view with purchase options
//

import SwiftUI

struct ProductDetailView: View {
    let productId: String
    @StateObject private var viewModel: ProductViewModel
    @EnvironmentObject var cartViewModel: CartViewModel
    @State private var quantity = 1
    @Environment(\.dismiss) var dismiss
    
    init(productId: String) {
        self.productId = productId
        let networkMonitor = NetworkMonitor()
        let repository = ProductRepository(networkMonitor: networkMonitor)
        _viewModel = StateObject(wrappedValue: ProductViewModel(repository: repository))
    }
    
    var body: some View {
        ZStack {
            if viewModel.isLoading {
                ProgressView()
            } else if let product = viewModel.selectedProduct {
                ScrollView {
                    VStack(spacing: 16) {
                        // Product Image
                        AsyncImage(url: URL(string: product.imageUrl)) { image in
                            image.resizable()
                                .scaledToFill()
                        } placeholder: {
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .overlay(Image(systemName: "photo"))
                        }
                        .frame(height: 300)
                        .clipped()
                        
                        VStack(alignment: .leading, spacing: 12) {
                            // Title
                            Text(product.name)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            // Rating
                            HStack {
                                Image(systemName: "star.fill")
                                    .foregroundColor(.yellow)
                                Text("\(String(format: "%.1f", product.rating))")
                                Text("(\(product.reviewCount) reviews)")
                                    .foregroundColor(.gray)
                            }
                            .font(.subheadline)
                            
                            // Price
                            HStack(spacing: 8) {
                                Text("₹\(String(format: "%.2f", product.price))")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.green)
                                
                                Text("₹\(String(format: "%.2f", product.originalPrice))")
                                    .strikethrough()
                                    .foregroundColor(.gray)
                                
                                Text("-\(product.discount)%")
                                    .font(.caption)
                                    .foregroundColor(.red)
                            }
                            
                            // Category
                            Text("Category: \(product.category)")
                                .font(.caption)
                                .foregroundColor(.gray)
                            
                            Divider()
                            
                            // Description
                            VStack(alignment: .leading) {
                                Text("Description")
                                    .fontWeight(.bold)
                                Text(product.description)
                                    .foregroundColor(.gray)
                            }
                            
                            // Stock
                            HStack {
                                Text("Stock: ")
                                Text("\(product.stockQuantity) available")
                                    .foregroundColor(product.stockQuantity > 0 ? .green : .red)
                            }
                            .font(.subheadline)
                            
                            // Quantity Selector
                            if product.stockQuantity > 0 {
                                VStack(alignment: .leading) {
                                    Text("Quantity")
                                        .fontWeight(.bold)
                                    HStack {
                                        Button(action: { if quantity > 1 { quantity -= 1 } }) {
                                            Image(systemName: "minus")
                                                .frame(width: 40, height: 40)
                                                .background(Color.gray.opacity(0.2))
                                                .cornerRadius(4)
                                        }
                                        
                                        Text("\(quantity)")
                                            .frame(maxWidth: .infinity)
                                            .padding()
                                            .border(Color.gray.opacity(0.3))
                                        
                                        Button(action: { if quantity < product.stockQuantity { quantity += 1 } }) {
                                            Image(systemName: "plus")
                                                .frame(width: 40, height: 40)
                                                .background(Color.gray.opacity(0.2))
                                                .cornerRadius(4)
                                        }
                                    }
                                }
                                
                                // Add to Cart Button
                                Button(action: {
                                    cartViewModel.addToCart(product, quantity: quantity)
                                }) {
                                    Text("Add to Cart")
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Color.blue)
                                        .foregroundColor(.white)
                                        .cornerRadius(8)
                                }
                            }
                        }
                        .padding()
                    }
                }
            } else {
                Text("Product not found")
            }
        }
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.getProductById(productId)
        }
    }
}

#Preview {
    NavigationStack {
        ProductDetailView(productId: "1")
            .environmentObject(CartViewModel(repository: CartRepository()))
    }
}
