//
//  ImageLoader.swift
//  GestorDeInventarioApp
//
//  Created by Mac on 7.11.25.
//

import SwiftUI
import Combine

class ImageLoader: ObservableObject {
    
    // opened variables to use from any point of program: image and state
    @Published var image: UIImage?
    @Published var isLoading = false
    
    // use this callback to skip loading if user scroll the list fast and we don't need to show image
    private var cancellable: AnyCancellable?
    
    // use this to prevent loading of the same image multiple times
    private static let cache = NSCache<NSString, UIImage>()
    
    func load(from urlString: String) {
        // here we ask if the image was loaded already, if it was - use it from cache
        if let cached = Self.cache.object(forKey: urlString as NSString) {
            self.image = cached
            return
        }
        
        // if not - checking url, if url is inorrect - nil, showing downloading progress circle
        guard let url = URL(string: urlString) else {
            self.image = nil
            return
        }
        
        self.isLoading = true
        
        // then start loading, if goes wrong - nil, if ok - cache, stopping downloading progress circle
        cancellable = URLSession.shared.dataTaskPublisher(for: url)
            .map { UIImage(data: $0.data) }
            .replaceError(with: nil)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] image in
                guard let self = self else { return }
                if let image = image {
                    Self.cache.setObject(image, forKey: urlString as NSString)
                    self.image = image
                } else {
                    self.image = nil
                }
                self.isLoading = false
            }
    }
    
    func cancel() {
        cancellable?.cancel()
    }
}
