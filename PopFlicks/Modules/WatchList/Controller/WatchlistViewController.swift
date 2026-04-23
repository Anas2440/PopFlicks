//
//  WatchlistViewController.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//


import UIKit
import SwiftData

final class WatchlistViewController: UITableViewController {

    var modelContext: ModelContext!

    private var movies: [WatchlistMovie] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Watchlist"

        fetchMovies()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchMovies() // refresh every time screen opens
    }
}

extension WatchlistViewController {

    private func fetchMovies() {
        let descriptor = FetchDescriptor<WatchlistMovie>()

        do {
            movies = try modelContext.fetch(descriptor)
            tableView.reloadData()
        } catch {
            print("Fetch failed:", error)
        }
    }
}

extension WatchlistViewController {

    override func tableView(_ tableView: UITableView,
                            numberOfRowsInSection section: Int) -> Int {
        movies.count
    }

    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "WatchListMovieCell",
            for: indexPath
        ) as? MovieTableViewCell else {
            return UITableViewCell()
        }

        let item = movies[indexPath.row]

        // Convert SwiftData model → DTO-like structure usage
        let fakeMovie = MovieDTO(
            id: item.id,
            title: item.title,
            posterPath: item.posterPath,
            releaseDate: nil,
            voteAverage: 0
        )

        cell.configure(with: fakeMovie)

        return cell
    }
}

extension WatchlistViewController {

    override func tableView(_ tableView: UITableView,
                            commit editingStyle: UITableViewCell.EditingStyle,
                            forRowAt indexPath: IndexPath) {

        if editingStyle == .delete {

            let item = movies[indexPath.row]

            modelContext.delete(item)

            do {
                try modelContext.save()
            } catch {
                print("Delete failed:", error)
            }

            movies.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }
}
