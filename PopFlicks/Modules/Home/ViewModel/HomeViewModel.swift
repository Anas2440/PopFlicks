//
//  HomeViewModel.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import Foundation

final class HomeViewModel {

    private let apiClient = APIClient()

    private(set) var movies: [MovieDTO] = []
    private var currentPage = 1
    private var isLoading = false
    private var totalPages = 1000 // TMDB usually large

    var onDataUpdated: (() -> Void)?
    var onError: ((String) -> Void)?
    var onLoadingStateChange: ((Bool) -> Void)?

    func fetchMovies() {

        guard !isLoading else { return }
        isLoading = true

        DispatchQueue.main.async {
            self.onLoadingStateChange?(true)
        }

        Task {
            do {
                let response: MovieResponse = try await apiClient.request(.popular(page: currentPage))

                self.movies.append(contentsOf: response.results)
                self.currentPage += 1
                self.isLoading = false

                DispatchQueue.main.async {
                    self.onLoadingStateChange?(false)
                    self.onDataUpdated?()
                }

            } catch {
                self.isLoading = false

                DispatchQueue.main.async {
                    self.onLoadingStateChange?(false)
                    self.onError?(error.localizedDescription)
                }
            }
        }
    }

    func movie(at index: Int) -> MovieDTO {
        return movies[index]
    }

    var numberOfItems: Int {
        return movies.count
    }
}
