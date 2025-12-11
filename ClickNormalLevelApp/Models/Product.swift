//
//  Product.swift
//  ClickNormalLevelApp
//
//  Created by Behruz Norov on 11/12/25.
//

import Foundation

struct Product: Codable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let image: String
}

typealias Products = [Product]
