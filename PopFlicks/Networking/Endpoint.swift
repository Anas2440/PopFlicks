//
//  Endpoint.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import Foundation

enum Endpoint {
    case popular(page: Int)
    case search(query: String, page: Int)
    case movieDetail(id: Int)
    case credits(id: Int)
    case similar(id: Int)

    var path: String {
        switch self {
        case .popular:
            return "/movie/popular"
        case .search:
            return "/search/movie"
        case .movieDetail(let id):
            return "/movie/\(id)"
        case .credits(let id):
            return "/movie/\(id)/credits"
        case .similar(let id):
            return "/movie/\(id)/similar"
        }
    }

    var queryItems: [URLQueryItem] {
        var items: [URLQueryItem] = []

        // 🔑 REQUIRED for all endpoints
        items.append(URLQueryItem(name: "api_key", value: APIConstants.apiKey))

        switch self {

        case .popular(let page):
            items.append(URLQueryItem(name: "page", value: "\(page)"))

        case .search(let query, let page):
            items.append(URLQueryItem(name: "query", value: query))
            items.append(URLQueryItem(name: "page", value: "\(page)"))

        case .movieDetail, .credits, .similar:
            break
        }

        return items
    }
}

enum APIConstants {
    static let apiKey = "16a92b39ac750d7fe359ca2f59accbce"
}
