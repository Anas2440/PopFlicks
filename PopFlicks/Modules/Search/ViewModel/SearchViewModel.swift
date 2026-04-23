//
//  SearchViewModel.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import Foundation

final class SearchViewModel {

    private let apiClient = APIClient()

    private(set) var movies: [MovieDTO] = []
    private var currentPage = 1
    private var isLoading = false

    private var searchWorkItem: DispatchWorkItem?

    var onDataUpdated: (() -> Void)?
    var onError: ((String) -> Void)?

    func search(query: String) {
        // Cancel previous call
        searchWorkItem?.cancel()

        let workItem = DispatchWorkItem { [weak self] in
            Task {
                await self?.performSearch(query: query)
            }
        }

        searchWorkItem = workItem

        // Debounce 300ms
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3, execute: workItem)
    }

    private func performSearch(query: String) async {
        guard !query.isEmpty else {
            DispatchQueue.main.async {
                self.movies = []
                self.onDataUpdated?()
            }
            return
        }

        guard !isLoading else { return }
        isLoading = true
        currentPage = 1

        do {
            let response: MovieResponse = try await apiClient.request(
                .search(query: query, page: currentPage)
            )

            self.movies = response.results
            self.isLoading = false

            DispatchQueue.main.async {
                self.onDataUpdated?()
            }

        } catch {
            self.isLoading = false
            DispatchQueue.main.async {
                self.onError?(error.localizedDescription)
            }
        }
    }

    func movie(at index: Int) -> MovieDTO {
        movies[index]
    }

    var numberOfItems: Int {
        movies.count
    }
}
