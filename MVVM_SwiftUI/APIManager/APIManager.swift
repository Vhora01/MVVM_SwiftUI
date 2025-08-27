//
//  APIManager.swift
//  ProductAPIDemo
//
//  Created by Prakash on 29/04/25.
//

import Foundation

enum NetworkError : Error{
    case inValidURL
    case inValidResponse
}
final class APIManager{
    func request<T:Decodable>(url:String) async throws->T{
        guard let url = URL(string: url) else {
            throw NetworkError.inValidURL
        }
        let (data,response) = try await URLSession.shared.data(from: url)
        
        guard (response as? HTTPURLResponse)?.statusCode == 200 else{
            throw NetworkError.inValidResponse
        }
        return try JSONDecoder().decode(T.self, from: data)
    }
}
