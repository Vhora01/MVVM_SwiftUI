//
//  ProductView.swift
//  ProductAPIDemo
//
//  Created by Prakash on 29/04/25.
//

import SwiftUI

struct ProductView: View {
    
    @StateObject var viewModel = ProductViewModel()
    
    var body: some View {
        VStack {
            List(viewModel.products) { product in
                ProductRowView(product: product)
            }
            
        }
        .navigationTitle("Products")
        .task {
            await viewModel.fetchProducts()
        }
    }
}

#Preview {
    NavigationStack{
        ProductView()
    }
}
