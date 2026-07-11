//
//  CheckoutView.swift
//  Checkout view for order confirmation
//

import SwiftUI

struct CheckoutView: View {
    @EnvironmentObject var cartViewModel: CartViewModel
    @Environment(\.dismiss) var dismiss
    @State private var isProcessing = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        // Order Summary
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Order Summary")
                                .font(.headline)
                            
                            Divider()
                            
                            ForEach(cartViewModel.cart.items) { item in
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(item.product.name)
                                            .lineLimit(1)
                                        Text("Qty: \(item.quantity)")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                    }
                                    Spacer()
                                    Text("₹\(String(format: "%.2f", item.totalPrice))")
                                        .fontWeight(.bold)
                                }
                            }
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                        
                        // Price Breakdown
                        VStack(spacing: 12) {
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
                            
                            HStack {
                                Text("Shipping")
                                Spacer()
                                Text("Free")
                                    .foregroundColor(.green)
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
                        }
                    }
                }
                
                VStack(spacing: 12) {
                    Button(action: handleCheckout) {
                        if isProcessing {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text("Complete Order")
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                    .disabled(isProcessing)
                    
                    Button(action: { dismiss() }) {
                        Text("Back to Cart")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.blue, lineWidth: 2)
                            }
                    }
                    .foregroundColor(.blue)
                }
            }
            .padding()
            .navigationTitle("Checkout")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private func handleCheckout() {
        isProcessing = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            isProcessing = false
            cartViewModel.clearCart()
            dismiss()
        }
    }
}

#Preview {
    CheckoutView()
        .environmentObject(CartViewModel(repository: CartRepository()))
}
