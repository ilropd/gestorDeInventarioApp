//
//  Product.swift
//  GestorDeInventarioApp
//
//  Created by Mac on 7.11.25.
//

import Foundation

struct Product: Identifiable, Codable {
    var id = UUID()
    var name: String
    var price: Float
    var imageUrl: String

    init(name: String, price: Float, imageUrl: String = "") {
        self.name = name
        self.price = price
        self.imageUrl = imageUrl
    }
}


extension Product {
    
    // here is preset of products to show
    // the second one has wrong url to show how works placeholder
    static let sampleProducts = [
        Product(name: "Banana", price: 2.55, imageUrl: "https://picsum.photos/200/200?random=1"),
        Product(name: "Milk", price: 1.2, imageUrl: "https://picsddum.photos/200/200?random=2"),
        Product(name: "Meat", price: 35.6, imageUrl: "https://picsum.photos/200/200?random=3")
    ]
}
