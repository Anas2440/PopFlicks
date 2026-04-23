//
//  CastCollectionViewCell.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import UIKit

final class CastCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()

        imageView.layer.cornerRadius = 8
        imageView.clipsToBounds = true
        imageView.contentMode = .scaleAspectFill
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        imageView.image = nil
        nameLabel.text = nil
    }

    func configure(with cast: CastDTO) {
        nameLabel.text = cast.name

        guard let path = cast.profilePath else { return }

        let urlString = "https://image.tmdb.org/t/p/w200\(path)"

        ImageLoader.shared.load(urlString) { [weak self] image in
            self?.imageView.image = image
        }
    }
}
