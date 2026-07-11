//
//  ProductCardView.swift
//  Reusable product card component
//

import SwiftUI

struct ProductCardView: View {
    let product: Product
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Image
            AsyncImage(url: URL(string: product.imageUrl)) { image in
                image.resizable()
                    .scaledToFill()
            } placeholder: {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .overlay(Image(systemName: "photo"))
            }
            .frame(height: 150)
            .clipped()
            .cornerRadius(8)
            
            // Content
            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .lineLimit(2)
                
                // Price
                HStack(spacing: 4) {
                    Text("₹\(String(format: "%.0f", product.price))")
                        .fontWeight(.bold)
                        .foregroundColor(.green)
                    
                    Text("₹\(String(format: "%.0f", product.originalPrice))")
                        .font(.caption)
                        .strikethrough()
                        .foregroundColor(.gray)
                }
                .font(.caption)
                
                // Rating
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text(String(format: "%.1f", product.rating))
                        .font(.caption)
                }
            }
        }
        .background(Color.white)
        .cornerRadius(8)
        .shadow(radius: 2)
    }
}

#Preview {
    ProductCardView(product: Product(
        id: "1",
        name: "Sample Product",
        description: "This is a sample product",
        price: 999,
        originalPrice: 1999,
        imageUrl: "https://via.placeholder.com/150",
        category: "Electronics",
        rating: 4.5,
        reviewCount: 128,
        stockQuantity: 50,
        isFavorite: false,
        tags: ["new", "popular"]
    ))
}
