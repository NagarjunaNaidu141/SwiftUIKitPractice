//
//  ProductModel.swift
//  PracticeUIKit_1
//
//  Created by Nagarjuna Naidu on 14/10/25.
//
struct ProductResponse: Codable{
    let products: [ProductModel]
}
struct ProductModel: Codable{
    let id: Int
    let title: String
    let description: String?
    let price: Double
    let tags: [String]?
    let thumbnail: String?
    let category: String
}
