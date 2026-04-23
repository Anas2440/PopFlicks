//
//  APIClient.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import Foundation

final class APIClient {

    private let apiKey = "16a92b39ac750d7fe359ca2f59accbce"
    private let baseURL = "https://api.themoviedb.org/3"

    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        var components = URLComponents(string: baseURL + endpoint.path)!
        
        var queryItems = endpoint.queryItems
        queryItems.append(URLQueryItem(name: "api_key", value: apiKey))
        components.queryItems = queryItems
        
        guard let url = components.url else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(T.self, from: data)
    }
}
