//
//  CachedAsyncImage.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 23.02.2026.
//

import SwiftUI
import Combine

struct CachedAsyncImage<Content: View, PlaceHolder: View>: View {
    
    @Environment(\.displayScale) var displayScale
    @StateObject private var loader = ImageLoader()
    let url: URL?
    let resizeTo: CGSize?
    let content: (Image) -> Content
    let placeHolder: () -> PlaceHolder
    
    var body: some View {
        Group {
            if let uiImage = loader.image {
                self.content(Image(uiImage: uiImage))
            } else {
                placeHolder()
            }
        }
        .task {
            if let url {
                await loader.fetchImage(
                    from: url,
                    scale: displayScale,
                    downsampleToSize: resizeTo
                )
            }
        }
    }
}
