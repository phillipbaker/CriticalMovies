//
//  CriticsPicksCell.swift
//  CriticalMovies
//
//  Created by Phillip Baker on 9/22/21.
//

import Foundation
import UIKit

class CriticsPicksCell: UICollectionViewCell, MovieCell {
    var onReuse: () -> Void = {}
    var imageView = UIImageView.makeMovieImageView()
    var imageService = ImageService()
    
    private(set) var titleLabel = UILabel.makeLabel(withTextStyle: .headline)
    private(set) var dateLabel = UILabel.makeLabel(withTextStyle: .caption1, andTextColor: .secondaryLabel)
    private(set) var bylineLabel = UILabel.makeLabel(withTextStyle: .caption1, andTextColor: .tintColor)
    private(set) var descriptionLabel = UILabel.makeLabel(withTextStyle: .subheadline, andTextColor: .secondaryLabel)
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    func displayContent(for movie: Movie) {
        fetchMovieImage(for: movie)
        titleLabel.text = movie.title
        descriptionLabel.text = movie.summary
        dateLabel.text = movie.publicationDate?.formatted(date: .abbreviated, time: .omitted).uppercased() ?? "Unknown Date"
        bylineLabel.text = movie.byline.uppercased()
    }
    
    private func fetchMovieImage(for movie: Movie) {
        /// Image set to placeholder by default so we just return.
        guard let imageUrl = movie.image else { return }
        
        /// Using optional try because we set the image on imageView and reset to the placeholder in onReuse.
        let token = imageService.downloadImage(from: imageUrl) { result in
            let image = try? result.get()
            
            DispatchQueue.main.async {
                self.imageView.image = image
                self.imageView.contentMode = .scaleAspectFill
            }
        }
        
        onReuse = {
            guard let token = token else { return }
            self.imageService.cancelImageRequest(token)
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        onReuse()
        imageView.image = MovieImage.placeholder
        imageView.contentMode = .center
    }
    
    private func setupView() {
        contentView.addSubview(imageView)
        contentView.addSubview(dateLabel)
        contentView.addSubview(titleLabel)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(bylineLabel)
        
        contentView.clipsToBounds = true
        contentView.layer.cornerRadius = 20
        contentView.layer.cornerCurve = .continuous
        contentView.backgroundColor = UIColor.descriptionBackground
        
        imageView.setContentCompressionResistancePriority(.defaultLow, for: .vertical)
        
        let padding: CGFloat = 12
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            dateLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 16),
            dateLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: padding),
            dateLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            
            titleLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 8),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: padding),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: padding),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            
            bylineLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: padding),
            bylineLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: padding),
            bylineLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -padding),
            bylineLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16)
        ])
    }
}
