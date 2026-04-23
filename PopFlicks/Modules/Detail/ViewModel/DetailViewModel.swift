//
//  DetailViewModel.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import Foundation
import SwiftData

final class DetailViewModel {

    private let apiClient = APIClient()

    let movieId: Int

    var detail: MovieDetailDTO?
    var cast: [CastDTO] = []
    var similar: [MovieDTO] = []

    var onUpdate: (() -> Void)?
    var onError: ((String) -> Void)?
    var onLoadingStateChange: ((Bool) -> Void)?

    init(movieId: Int) {
        self.movieId = movieId
    }

    func fetchAll() {

        onLoadingStateChange?(true)

        Task { [weak self] in
            guard let self else { return }

            async let detailTask: MovieDetailDTO = self.fetchDetail()
            async let castTask: [CastDTO] = self.fetchCast()
            async let similarTask: [MovieDTO] = self.fetchSimilar()

            do {
                self.detail = try await detailTask
                self.cast = try await castTask
                self.similar = try await similarTask

                DispatchQueue.main.async {
                    self.onLoadingStateChange?(false)
                    self.onUpdate?()
                }

            } catch {
                DispatchQueue.main.async {
                    self.onLoadingStateChange?(false)
                    // optional: onError?(error.localizedDescription)
                }
            }
        }
    }

    private func fetchDetail() async throws -> MovieDetailDTO {
        let data: MovieDetailDTO = try await apiClient.request(.movieDetail(id: movieId))
        return data
    }

    private func fetchCast() async throws -> [CastDTO] {
        let data: CreditsResponse = try await apiClient.request(.credits(id: movieId))
        return data.cast
    }

    private func fetchSimilar() async throws -> [MovieDTO] {
        let data: MovieResponse = try await apiClient.request(.similar(id: movieId))
        return data.results
    }
}
