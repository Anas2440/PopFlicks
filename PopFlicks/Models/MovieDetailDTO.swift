//
//  MovieDetailDTO.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import Foundation

struct MovieDetailDTO: Decodable {
    let id: Int
    let title: String
    let overview: String
    let runtime: Int?
    let genres: [Genre]
    let voteAverage: Double
    let posterPath: String?

    struct Genre: Decodable {
        let name: String
    }

    enum CodingKeys: String, CodingKey {
        case id, title, overview, runtime, genres
        case voteAverage = "vote_average"
        case posterPath = "poster_path"
    }
}

struct CreditsResponse: Decodable {
    let cast: [CastDTO]
}

struct CastDTO: Decodable {
    let name: String
    let profilePath: String?

    enum CodingKeys: String, CodingKey {
        case name
        case profilePath = "profile_path"
    }
}
