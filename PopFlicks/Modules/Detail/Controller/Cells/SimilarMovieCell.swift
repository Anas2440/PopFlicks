//
//  SimilarMovieCell.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import UIKit

final class SimilarMovieCell: UICollectionViewCell {

    @IBOutlet weak var imageView: UIImageView!

    override func awakeFromNib() {
        super.awakeFromNib()

        imageView.layer.cornerRadius = 8
        imageView.clipsToBounds = true
        imageView.contentMode = .scaleAspectFill
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        imageView.image = nil
    }

    func configure(with movie: MovieDTO) {

        guard let path = movie.posterPath else { return }

        let urlString = "https://image.tmdb.org/t/p/w300\(path)"

        ImageLoader.shared.load(urlString) { [weak self] image in
            self?.imageView.image = image
        }
    }
}
