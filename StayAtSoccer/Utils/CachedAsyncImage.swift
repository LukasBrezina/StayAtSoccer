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
// Content / Placeholder are generics: Swift needs the exact view type the closures return
struct CachedAsyncImage<Content: View, Placeholder: View>: View {
    let url: URL?
    // content gets the loaded Image and returns a view built from it
    // placeholder takes nothing and returns the view shown while loading
    // @ViewBuilder lets the closures be written like a body (if/else, several views, no return)
    @ViewBuilder let content: (Image) -> Content
    @ViewBuilder let placeholder: () -> Placeholder

    // nil = not loaded yet -> placeholder is shown
    @State
    private var uiImage: UIImage?

    var body: some View {
        Group {
            if let uiImage {
                // call the caller's closure with the loaded image
                content(Image(uiImage: uiImage))
            } else {
                placeholder()
            }
        }
        // starts load() when the view appears, cancels it when it disappears
        // and restarts it when the url changes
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
