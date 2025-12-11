//
//  NetworkService.swift
//  ClickNormalLevelApp
//
//  Created by Behruz Norov on 11/12/25.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case noData
    case decodingError
    case serverError(String)
    
    var localizedDescription: String {
        switch self {
        case .invalidURL:
            return "URL noto'g'ri"
        case .noData:
            return "Ma'lumot topilmadi"
        case .decodingError:
            return "Ma'lumotni o'qishda xatolik"
        case .serverError(let message):
            return "Server xatosi: \(message)"
        }
    }
}

protocol NetworkServiceProtocol {
    func fetchProducts() async throws -> Products
}

class NetworkService: NetworkServiceProtocol {
    static let shared = NetworkService()
    private init() {}
    
    private let baseURL = "https://fakestoreapi.com/products"
    
    func fetchProducts() async throws -> Products {
        guard let url = URL(string: baseURL) else {
            throw NetworkError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.serverError("HTTP xatosi")
        }
        
        do {
            let products = try JSONDecoder().decode(Products.self, from: data)
            return products
        } catch {
            throw NetworkError.decodingError
        }
    }
}
