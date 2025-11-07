//
//  EditProductView.swift
//  GestorDeInventarioApp
//
//  Created by Mac on 7.11.25.
//

import SwiftUI

struct DetailProductView: View {
    
    // use for close view and go back to previous
    @Environment(\.presentationMode) var presentationMode
    
    // use for control actual state of product list
    @ObservedObject var viewModel: ProductViewModel

    // local variables to control view
    @State var product: Product
    @State private var priceText: String = ""
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var success = false
    @State private var animate = false

    var body: some View {
        VStack(spacing: 20) {
            // asyncronic loading of image
            AsyncProductImage(
                url: product.imageUrl
            )
                .frame(width: 200, height: 200)
                .scaleEffect(animate ? 1.1 : 1.0)

            TextField("Product name", text: $product.name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)

            // field for price with controlling of valid symbosl - no letters, only numbers and .
            TextField("Price", text: $priceText)
                .keyboardType(.decimalPad)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)
                .onChange(of: priceText) { newValue in
                    let filtered = newValue.filter { "0123456789.".contains($0) }
                    if filtered != newValue {
                        priceText = filtered
                    }
                }

            Spacer()
        }
        .navigationTitle("Edit Product")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            // to keep buttons of Cancel and Save on the top
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Cancel") {
                    presentationMode.wrappedValue.dismiss()
                }
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    saveProduct()
                }
            }
        }
        .onAppear {
            priceText = String(format: "%.2f", product.price)
        }
        // show alerts according to the subject with OK button to close
        .alert(alertMessage, isPresented: $showAlert) {
            Button("OK") {
                if success {
                    presentationMode.wrappedValue.dismiss()
                }
            }
        }
    }

    // changing data of product
    private func saveProduct() {
        
        // erasing whitespaces
        let trimmedName = product.name.trimmingCharacters(in: .whitespacesAndNewlines)
        
        // checking if data of name is valid, if not - alert
        guard !trimmedName.isEmpty else {
            alertMessage = "The name cannot be empty."
            showAlert = true
            return
        }

        // guarging new name
        product.name = trimmedName

        // checkin if data of price is valid, if not - alert
        guard let newPrice = Float(priceText) else {
            alertMessage = "Price must be a valid number."
            showAlert = true
            return
        }
        
        product.price = newPrice

        // updating data in viewModel
        viewModel.updateProduct(product)
        
        // show success alert
        success = true
        alertMessage = "Success! Product updated."
        showAlert = true
        
        withAnimation(.easeInOut(duration: 0.3)) {
            animate.toggle()
        }
    }
}
