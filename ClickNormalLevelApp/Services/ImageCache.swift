//
//  ImageCache.swift
//  ClickNormalLevelApp
//
//  Created by Behruz Norov on 11/12/25.
//

import UIKit

class ImageCache {
    static let shared = ImageCache()
    private init() {}
    
    private let cache = NSCache<NSString, UIImage>()
    
    func getImage(for url: String) -> UIImage? {
        return cache.object(forKey: url as NSString)
    }
    
    func setImage(_ image: UIImage, for url: String) {
        cache.setObject(image, forKey: url as NSString)
    }
    
    func loadImage(from urlString: String) async throws -> UIImage {
        if let cachedImage = getImage(for: urlString) {
            return cachedImage
        }
        
        guard let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        guard let image = UIImage(data: data) else {
            throw NetworkError.noData
        }
        
        setImage(image, for: urlString)
        return image
    }
}
