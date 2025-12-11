//
//  ProductsViewModel.swift
//  ClickNormalLevelApp
//
//  Created by Behruz Norov on 11/12/25.
//

import Foundation

// MARK: - Products ViewModel
class ProductsViewModel {
    
    private let networkService: NetworkServiceProtocol
    private(set) var products: Products = []
    private(set) var isLoading: Bool = false
    private(set) var errorMessage: String?
    
    var onProductsUpdated: (() -> Void)?
    var onLoadingStateChanged: ((Bool) -> Void)?
    var onError: ((String) -> Void)?
    
    init(networkService: NetworkServiceProtocol = NetworkService.shared) {
        self.networkService = networkService
    }
    
    var numberOfProducts: Int {
        return products.count
    }
    
    func product(at index: Int) -> Product {
        return products[index]
    }
    
    func fetchProducts() {
        isLoading = true
        errorMessage = nil
        onLoadingStateChanged?(true)
        
        Task {
            do {
                let fetchedProducts = try await networkService.fetchProducts()
                
                await MainActor.run {
                    self.products = fetchedProducts
                    self.isLoading = false
                    self.onLoadingStateChanged?(false)
                    self.onProductsUpdated?()
                }
            } catch let error as NetworkError {
                await MainActor.run {
                    self.isLoading = false
                    self.errorMessage = error.localizedDescription
                    self.onLoadingStateChanged?(false)
                    self.onError?(error.localizedDescription)
                }
            } catch {
                await MainActor.run {
                    self.isLoading = false
                    self.errorMessage = "Noma'lum xatolik yuz berdi"
                    self.onLoadingStateChanged?(false)
                    self.onError?("Noma'lum xatolik yuz berdi")
                }
            }
        }
    }
}
