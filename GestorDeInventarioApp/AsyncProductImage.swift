//
//  AsyncProductImage.swift
//  GestorDeInventarioApp
//
//  Created by Mac on 7.11.25.
//
import SwiftUI
import Combine

struct AsyncProductImage: View {
    
    // using async loader
    @StateObject private var loader = ImageLoader()
    
    // variables
    let url: String
    let placeholder: Image
    
    // constructor with default "bad" image loading
    init(url: String, placeholder: Image = Image(systemName: "photo.badge.exclamationmark")) {
        self.url = url
        self.placeholder = placeholder
    }
    
    // 3 possible states:
    // - if - waiting for image loading, showing progress circle
    // - else if - showing dowloaded image
    // - else - wrong url or any other problem - showing icon photo.badge.exclamationmark
    var body: some View {
        ZStack {
            if loader.isLoading {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle())
            } else if let image = loader.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
            } else {
                placeholder
                    .resizable()
                    .scaledToFit()
                    .foregroundColor(.red)
            }
        }
        .onAppear {
            loader.load(from: url)
        }
    }
}
