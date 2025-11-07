//
//  ProductViewModel.swift
//  GestorDeInventarioApp
//
//  Created by Mac on 7.11.25.
//

import SwiftUI
import Combine
import Foundation

class ProductViewModel: ObservableObject {
    
    // looking for changes of variables and change them in every view
    @Published var products: [Product] = []
    @Published var isLoading = false

    // use this to get inicial list of products
    init() {
        loadProducts()
    }

    // simulating of asyncronic loading from database, but we have our own preset
    // analog of couroutin process
    func loadProducts() {
        isLoading = true
        DispatchQueue.global(qos: .userInitiated).asyncAfter(deadline: .now() + 0.5) {
            let loadedProducts = Product.sampleProducts
            DispatchQueue.main.async {
                self.products = loadedProducts
                self.isLoading = false
            }
        }
    }
    
    // function of changing on detail view page
    func updateProduct(_ updatedProduct: Product) {
        if let index = products.firstIndex(where: { $0.id == updatedProduct.id }) {
            products[index] = updatedProduct
        }
    }
}

