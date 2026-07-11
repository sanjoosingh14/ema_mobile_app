//
//  CartView.swift
//  Shopping cart view
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject var cartViewModel: CartViewModel
    @Environment(\.dismiss) var dismiss
    @State private var showCheckout = false
    
    var body: some View {
        ZStack {
            if cartViewModel.cart.items.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "cart")
                        .font(.system(size: 48))
                        .foregroundColor(.gray)
                    Text("Your cart is empty")
                        .font(.headline)
                    NavigationLink(destination: ProductListView()) {
                        Text("Continue Shopping")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                    .padding()
                }
            } else {
                VStack {
                    List {
                        ForEach(cartViewModel.cart.items) { item in
                            CartItemRowView(item: item) { id in
                                cartViewModel.removeFromCart(id)
                            }
                        }
                    }
                    .listStyle(.plain)
                    
                    VStack(spacing: 12) {
                        Divider()
                        
                        HStack {
                            Text("Subtotal")
                            Spacer()
                            Text("₹\(String(format: "%.2f", cartViewModel.cart.subtotal))")
                        }
                        
                        HStack {
                            Text("Tax (10%)")
                            Spacer()
                            Text("₹\(String(format: "%.2f", cartViewModel.cart.tax))")
                        }
                        
                        Divider()
                        
                        HStack {
                            Text("Total")
                                .font(.headline)
                            Spacer()
                            Text("₹\(String(format: "%.2f", cartViewModel.cart.total))")
                                .font(.headline)
                                .foregroundColor(.green)
                        }
                        
                        Button(action: { showCheckout = true }) {
                            Text("Proceed to Checkout")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Shopping Cart")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showCheckout) {
            CheckoutView()
                .environmentObject(cartViewModel)
        }
    }
}

struct CartItemRowView: View {
    let item: CartItem
    let onDelete: (String) -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: item.product.imageUrl)) { image in
                image.resizable()
                    .scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 80, height: 80)
            .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(item.product.name)
                    .fontWeight(.bold)
                    .lineLimit(2)
                
                Text("₹\(String(format: "%.2f", item.product.price)) × \(item.quantity)")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Text("₹\(String(format: "%.2f", item.totalPrice))")
                    .fontWeight(.bold)
            }
            
            Spacer()
            
            Button(action: { onDelete(item.id) }) {
                Image(systemName: "trash")
                    .foregroundColor(.red)
            }
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    NavigationStack {
        CartView()
            .environmentObject(CartViewModel(repository: CartRepository()))
    }
}
