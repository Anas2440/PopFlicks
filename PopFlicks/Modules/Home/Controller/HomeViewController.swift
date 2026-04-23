//
//  HomeViewController.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import UIKit
import SwiftData

final class HomeTableViewController: UITableViewController {

    private let viewModel = HomeViewModel()
    var modelContext: ModelContext!
    
    private let loader = UIActivityIndicatorView(style: .large)

    override func viewDidLoad() {
        super.viewDidLoad()

        setupLoader()
        bindViewModel()

        viewModel.fetchMovies()
    }
    
    private func setupLoader() {
        loader.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(loader)

        NSLayoutConstraint.activate([
            loader.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loader.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func bindViewModel() {

        viewModel.onDataUpdated = { [weak self] in
            self?.tableView.reloadData()
        }

        viewModel.onError = { error in
            print("Error:", error)
        }

        viewModel.onLoadingStateChange = { [weak self] isLoading in
            DispatchQueue.main.async {
                if isLoading {
                    self?.loader.startAnimating()
                } else {
                    self?.loader.stopAnimating()
                }
            }
        }
    }
    
    @IBAction func searchAction(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        
        if let vc = storyboard.instantiateViewController(
            withIdentifier: "SearchViewController"
        ) as? SearchViewController {
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    @IBAction func openWatchlist(_ sender: Any) {

        let storyboard = UIStoryboard(name: "Main", bundle: nil)

        guard let vc = storyboard.instantiateViewController(
            withIdentifier: "WatchlistViewController"
        ) as? WatchlistViewController else { return }

        if let sceneDelegate = UIApplication.shared.connectedScenes
            .first?.delegate as? SceneDelegate {
            vc.modelContext = sceneDelegate.context
        }

        navigationController?.pushViewController(vc, animated: true)
    }
}

extension HomeTableViewController {

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfItems
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "MovieTableViewCell",
            for: indexPath
        ) as? MovieTableViewCell else {
            return UITableViewCell()
        }

        let movie = viewModel.movie(at: indexPath.row)
        cell.configure(with: movie)

        return cell
    }
    
    override func tableView(
        _ tableView: UITableView,
        willDisplay cell: UITableViewCell,
        forRowAt indexPath: IndexPath
    ) {
        let lastIndex = viewModel.numberOfItems - 1

        if indexPath.row == lastIndex {
            viewModel.fetchMovies()
        }
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let movie = viewModel.movie(at: indexPath.row)
        pushDetail(movieId: movie.id)
    }
}

extension UIViewController {

    func pushDetail(movieId: Int) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)

        guard let vc = storyboard.instantiateViewController(
            withIdentifier: "DetailViewController"
        ) as? DetailViewController else { return }

        vc.movieId = movieId

        if let sceneDelegate = UIApplication.shared.connectedScenes
            .first?.delegate as? SceneDelegate {
            vc.modelContext = sceneDelegate.context
        }

        navigationController?.pushViewController(vc, animated: true)
    }
}
