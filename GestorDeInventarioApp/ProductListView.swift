//
//  ProductListView.swift
//  GestorDeInventarioApp
//
//  Created by Mac on 7.11.25.
//

import SwiftUI

struct ProductListView: View {
    
    // viewmodel to connect data and view
    @StateObject private var viewModel = ProductViewModel()

    var body: some View {
        
        // use navigation window for "lazycolumn" of products for scrolling
        // use NavigationLink to support navigation between list view and detail view
        NavigationView {
            List(viewModel.products) { product in
                NavigationLink(destination: DetailProductView(viewModel: viewModel, product: product)) {
                    ProductRow(product: product)
                }
            }
            .navigationTitle("Inventory")
        }
    }
}

// represents every product as row
// use asyncronic product loader to get image or default icon
struct ProductRow: View {
    let product: Product

    var body: some View {
        HStack {
            AsyncProductImage(
                url: product.imageUrl
            )
                    .frame(width: 60, height: 60)
            VStack(alignment: .leading) {
                Text(product.name)
                    .font(.headline)
                Text("$\(product.price, specifier: "%.2f")")
                    .foregroundColor(.secondary)
            }
        }
    }
}
