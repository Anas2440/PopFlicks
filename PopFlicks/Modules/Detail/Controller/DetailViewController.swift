//
//  DetailViewController.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import UIKit
import SwiftData

final class DetailViewController: UIViewController {

    // MARK: - Public
    var movieId: Int!
    private let loader = UIActivityIndicatorView(style: .large)

    // MARK: - Dependencies
    private lazy var viewModel = DetailViewModel(movieId: movieId)
    var modelContext: ModelContext!

    // MARK: - Watchlist State
    private var isInWatchlist = false

    // MARK: - IBOutlets
    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var runtimeLabel: UILabel!
    @IBOutlet weak var genresLabel: UILabel!
    @IBOutlet weak var overviewLabel: UILabel!

    @IBOutlet weak var watchlistButton: UIButton!

    @IBOutlet weak var castCollectionView: UICollectionView!
    @IBOutlet weak var similarCollectionView: UICollectionView!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        setupCollections()
        setupLoader()
        bind()

        viewModel.fetchAll()
    }

    // MARK: - Setup
    private func setupCollections() {
        castCollectionView.delegate = self
        castCollectionView.dataSource = self

        similarCollectionView.delegate = self
        similarCollectionView.dataSource = self

        castCollectionView.collectionViewLayout = createHorizontalLayout(itemWidth: 100, itemHeight: 140)
        similarCollectionView.collectionViewLayout = createHorizontalLayout(itemWidth: 120, itemHeight: 180)
    }
    
    private func setupLoader() {
        loader.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(loader)

        NSLayoutConstraint.activate([
            loader.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loader.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func createHorizontalLayout(itemWidth: CGFloat, itemHeight: CGFloat) -> UICollectionViewFlowLayout {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: itemWidth, height: itemHeight)
        layout.minimumLineSpacing = 8
        return layout
    }

    // MARK: - Binding
    private func bind() {

        viewModel.onUpdate = { [weak self] in
            self?.updateUI()
        }

        viewModel.onLoadingStateChange = { [weak self] isLoading in
            DispatchQueue.main.async {
                if isLoading {
                    self?.loader.startAnimating()
                    self?.setUI(hidden: true)
                } else {
                    self?.loader.stopAnimating()
                    self?.setUI(hidden: false)
                }
            }
        }
    }

    // MARK: - UI Update
    private func setUI(hidden: Bool) {
        posterImageView.isHidden = hidden
        titleLabel.isHidden = hidden
        ratingLabel.isHidden = hidden
        runtimeLabel.isHidden = hidden
        genresLabel.isHidden = hidden
        overviewLabel.isHidden = hidden
        watchlistButton.isHidden = hidden
        castCollectionView.isHidden = hidden
        similarCollectionView.isHidden = hidden
    }
    
    private func updateUI() {
        guard let movie = viewModel.detail else { return }

        DispatchQueue.main.async { [weak self] in
            guard let self else { return }

            self.titleLabel.text = movie.title
            self.ratingLabel.text = "⭐️ \(movie.voteAverage)"
            self.overviewLabel.text = movie.overview
            self.runtimeLabel.text = "\(movie.runtime ?? 0) min"
            self.genresLabel.text = movie.genres.map { $0.name }.joined(separator: ", ")

            if let path = movie.posterPath {
                let urlString = "https://image.tmdb.org/t/p/w300\(path)"
                
                ImageLoader.shared.load(urlString) { [weak self] image in
                    self?.posterImageView.image = image
                }
            }

            self.castCollectionView.reloadData()
            self.similarCollectionView.reloadData()

            self.checkWatchlistStatus()
        }
    }

    // MARK: - Watchlist Logic

    private func checkWatchlistStatus() {
        guard let movie = viewModel.detail else { return }

        let movieId = movie.id

        let descriptor = FetchDescriptor<WatchlistMovie>(
            predicate: #Predicate { $0.id == movieId }
        )

        if let result = try? modelContext.fetch(descriptor) {
            isInWatchlist = !result.isEmpty
        } else {
            isInWatchlist = false
        }

        updateWatchlistButton()
    }

    private func updateWatchlistButton() {
        let title = isInWatchlist ? "Remove from Watchlist" : "Add to Watchlist"
        watchlistButton.setTitle(title, for: .normal)
    }

    @IBAction func watchlistTapped(_ sender: UIButton) {
        guard let movie = viewModel.detail else { return }

        if isInWatchlist {
            removeFromWatchlist(movie.id)
        } else {
            addToWatchlist(movie)
        }

        isInWatchlist.toggle()
        updateWatchlistButton()
    }

    private func addToWatchlist(_ movie: MovieDetailDTO) {
        let item = WatchlistMovie(
            id: movie.id,
            title: movie.title,
            posterPath: movie.posterPath
        )

        modelContext.insert(item)
    }

    private func removeFromWatchlist(_ id: Int) {
        let descriptor = FetchDescriptor<WatchlistMovie>(
            predicate: #Predicate { $0.id == id }
        )

        if let result = try? modelContext.fetch(descriptor) {
            result.forEach { modelContext.delete($0) }
        }
    }
}

extension DetailViewController: UICollectionViewDataSource, UICollectionViewDelegate {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == castCollectionView {
            return viewModel.cast.count
        } else {
            return viewModel.similar.count
        }
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        if collectionView == castCollectionView {

            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "CastCell",
                for: indexPath
            ) as? CastCollectionViewCell else {
                return UICollectionViewCell()
            }

            let cast = viewModel.cast[indexPath.item]
            cell.configure(with: cast)
            return cell

        } else {

            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "SimilarCell",
                for: indexPath
            ) as? SimilarMovieCell else {
                return UICollectionViewCell()
            }

            let movie = viewModel.similar[indexPath.item]
            cell.configure(with: movie)
            return cell
        }
    }
}
