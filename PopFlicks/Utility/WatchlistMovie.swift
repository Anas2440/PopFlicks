//
//  WatchlistMovie.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//


import SwiftData

@Model
class WatchlistMovie {
    @Attribute(.unique) var id: Int
    var title: String
    var posterPath: String?

    init(id: Int, title: String, posterPath: String?) {
        self.id = id
        self.title = title
        self.posterPath = posterPath
    }
}