//
//  ProductRowView.swift
//  ProductAPIDemo
//
//  Created by Prakash on 29/04/25.
//

import SwiftUI

struct ProductRowView: View {
    var product : Product
    var body: some View {
        HStack{
            if let url = URL(string: product.image) {
                AsyncImage(url: url) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 100,height: 100)
            }
            
            
            VStack(alignment:.leading){
                Text(product.title)
                    .font(.headline)
                Text(product.category)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }
}

#Preview {
    ProductRowView(product: Product.dummy)
}
