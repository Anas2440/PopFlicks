//
//  MovieTableViewCell.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import UIKit

final class MovieTableViewCell: UITableViewCell {

    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var yearLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    
    private var currentImageURL: String?

    override func prepareForReuse() {
        super.prepareForReuse()
        posterImageView.image = nil
    }

    func configure(with movie: MovieDTO) {
        titleLabel.text = movie.title
        ratingLabel.text = "⭐️ \(movie.voteAverage)"

        if let date = movie.releaseDate, date.count >= 4 {
            yearLabel.text = String(date.prefix(4))
        } else {
            yearLabel.text = "-"
        }

        posterImageView.image = nil

        guard let path = movie.posterPath else { return }
        
        let urlString = "https://image.tmdb.org/t/p/w300\(path)"
        
        ImageLoader.shared.load(urlString) { [weak self] image in
            self?.posterImageView.image = image
        }
    }
}
