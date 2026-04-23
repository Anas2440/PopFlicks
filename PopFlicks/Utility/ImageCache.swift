//
//  ImageCache.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import Foundation
import UIKit

final class ImageCache {
    static let shared = NSCache<NSString, UIImage>()
}

