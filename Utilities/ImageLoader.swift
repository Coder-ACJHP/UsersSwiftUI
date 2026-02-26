//
//  ImageLoader.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 23.02.2026.
//

import SwiftUI
import Combine

@MainActor
class ImageLoader: ObservableObject {
    
    @Published var image: UIImage?
    private static let cache = URLCache.shared
    
    func fetchImage(from url: URL, scale: CGFloat, downsampleToSize: CGSize? = nil) async {
        let request = URLRequest(url: url, cachePolicy: .returnCacheDataElseLoad, timeoutInterval: 10)
        
        if let cachedResponse = Self.cache.cachedResponse(for: request) {
            self.image = UIImage(data: cachedResponse.data)
            return
            
        } else {
            
            do {
                // Load image
                let (data, response) = try await URLSession.shared.data(for: request)
                // Store in cache
                let cachedData = CachedURLResponse(response: response, data: data)
                Self.cache.storeCachedResponse(cachedData, for: request)
                if let size = downsampleToSize {
                    // Downsample image and create an image
                    self.image = downsample(imageData: data, to: size, scale: scale)
                } else {
                    image = UIImage(data: data)
                }
                
            } catch {
                print("Image download error: \(error.localizedDescription)")
            }
        }
    }
    
    func downsample(imageData: Data, to pointSize: CGSize, scale: CGFloat) -> UIImage? {
        let imageSourceOptions = [kCGImageSourceShouldCache: false] as CFDictionary
        guard let imageSource = CGImageSourceCreateWithData(imageData as CFData, imageSourceOptions) else { return nil }
        
        let maxDimensionInPixels = max(pointSize.width, pointSize.height) * scale
        let downsampleOptions = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceShouldCacheImmediately: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: maxDimensionInPixels
        ] as CFDictionary
        
        guard let downsampledImage = CGImageSourceCreateThumbnailAtIndex(imageSource, 0, downsampleOptions) else { return nil }
        return  UIImage(cgImage: downsampledImage)
    }
}
