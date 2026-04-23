//
//  ImageLoader.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//


import UIKit

final class ImageLoader {

    static let shared = ImageLoader()

    private let cache = NSCache<NSString, UIImage>()

    private init() {}

    func load(_ urlString: String, completion: @escaping (UIImage?) -> Void) {

        if let cached = cache.object(forKey: urlString as NSString) {
            completion(cached)
            return
        }

        guard let url = URL(string: urlString) else {
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, error in

            guard let data, error == nil,
                  let image = UIImage(data: data) else {
                completion(nil)
                return
            }

            self?.cache.setObject(image, forKey: urlString as NSString)

            DispatchQueue.main.async {
                completion(image)
            }

        }.resume()
    }
}