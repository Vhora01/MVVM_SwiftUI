//
//  ProductViewModel.swift
//  ProductAPIDemo
//
//  Created by Prakash on 29/04/25.
//

import Foundation

@MainActor
class ProductViewModel : ObservableObject{
    @Published var products : [Product] = []
    private let manager = APIManager()
    
    func fetchProducts()async {
        do{
            products = try await manager.request(url: "https://fakestoreapi.com/products")
        }catch{
            print("Error:====\(error)")
        }
    }
}
