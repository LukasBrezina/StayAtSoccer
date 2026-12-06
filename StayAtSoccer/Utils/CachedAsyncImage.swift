//
//  CachedAsyncImage.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 23.11.26.
//
import SwiftUI

@MainActor
final class ImageCache {
    
    static let shared = ImageCache()
    
    // in-memory key-value store for url and data (image)
    private var storage: [URL: Data] = [:]

    func data(for url: URL) -> Data? {
        storage[url]
    }

    func set(_ data: Data, for url: URL) {
        storage[url] = data
    }
}

// own implementation instead of a package dependency, because package resolution kept failing
struct CachedAsyncImage<Content: View, Placeholder: View>: View {
    let url: URL?
    @ViewBuilder let content: (Image) -> Content
    @ViewBuilder let placeholder: () -> Placeholder

    @State
    private var uiImage: UIImage?

    var body: some View {
        Group {
            if let uiImage {
                content(Image(uiImage: uiImage))
            } else {
                placeholder()
            }
        }
        .task(id: url) {
            await load()
        }
    }

    private func load() async {
        guard let url else {
            return
        }

        // set image from cache if present
        if let data = ImageCache.shared.data(for: url) {
            uiImage = UIImage(data: data)
            return
        }

        // if not cached, fetch it and store it in the cache
        guard let (data, _) = try? await URLSession.shared.data(from: url),
              let image = UIImage(data: data) else {return }
        ImageCache.shared.set(data, for: url)
        uiImage = image
    }
}
