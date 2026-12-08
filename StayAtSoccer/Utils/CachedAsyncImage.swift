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
    
    // in-memory store for already decoded images
    // NSCache frees entries automatically when the system runs low on memory
    private let storage = NSCache<NSURL, UIImage>()

    func image(for url: URL) -> UIImage? {
        storage.object(forKey: url as NSURL)
    }

    func set(_ image: UIImage, for url: URL) {
        storage.setObject(image, forKey: url as NSURL)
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
        if let cached = ImageCache.shared.image(for: url) {
            uiImage = cached
            return
        }

        // if not cached, fetch it and store it in the cache
        guard let (data, _) = try? await URLSession.shared.data(from: url),
              let image = UIImage(data: data) else { return }
        ImageCache.shared.set(image, for: url)
        uiImage = image
    }
}
