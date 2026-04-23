//
//  MovieResponse.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import Foundation

struct MovieResponse: Decodable {
    let page: Int
    let results: [MovieDTO]
}

struct MovieDTO: Decodable {
    let id: Int
    let title: String
    let posterPath: String?
    let releaseDate: String?
    let voteAverage: Double

    enum CodingKeys: String, CodingKey {
        case id, title
        case posterPath = "poster_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
    }
}
