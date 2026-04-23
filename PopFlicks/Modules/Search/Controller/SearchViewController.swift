//
//  SearchViewController.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import UIKit
import SwiftData

final class SearchViewController: UITableViewController {

    private let viewModel = SearchViewModel()
    private let searchBar = UISearchBar()
    var modelContext: ModelContext!

    override func viewDidLoad() {
        super.viewDidLoad()

        setupSearchBar()
        bindViewModel()
    }

    private func setupSearchBar() {
        searchBar.placeholder = "Search movies..."
        searchBar.delegate = self
        navigationItem.titleView = searchBar
    }

    private func bindViewModel() {
        viewModel.onDataUpdated = { [weak self] in
            self?.tableView.reloadData()
            if self?.viewModel.numberOfItems == 0 {
                self?.tableView.setEmptyMessage("No results found")
            } else {
                self?.tableView.restore()
            }
        }

        viewModel.onError = { error in
            print("Error:", error)
        }
    }
}

extension SearchViewController: UISearchBarDelegate {

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        viewModel.search(query: searchText)
    }
}

extension SearchViewController {

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfItems
    }

    override func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "MovieCell",
            for: indexPath
        ) as? MovieTableViewCell else {
            return UITableViewCell()
        }

        let movie = viewModel.movie(at: indexPath.row)
        cell.configure(with: movie)

        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let movie = viewModel.movie(at: indexPath.row)
        pushDetail(movieId: movie.id)
    }
}

extension UITableView {

    func setEmptyMessage(_ message: String) {
        let label = UILabel()
        label.text = message
        label.textAlignment = .center
        label.textColor = .gray
        backgroundView = label
    }

    func restore() {
        backgroundView = nil
    }
}
