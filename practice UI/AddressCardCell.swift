//
//  AddressCardCell.swift
//  practice UI
//
//  Created by Shreya Rangappagari on 25/02/26.
//

/*import UIKit

class AddressCardCell: UICollectionViewCell {
    
    private let addressCardView = AddressCardView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupCell() {
        contentView.backgroundColor = .clear
        backgroundColor = .clear
        
        addressCardView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(addressCardView)
        
        NSLayoutConstraint.activate([
            addressCardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            addressCardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            addressCardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            addressCardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])
    }
    
    // IMPORTANT: Override this for self-sizing cells
    override func preferredLayoutAttributesFitting(_ layoutAttributes: UICollectionViewLayoutAttributes) -> UICollectionViewLayoutAttributes {
        let targetSize = CGSize(width: layoutAttributes.frame.width, height: 0)
        layoutAttributes.frame.size = contentView.systemLayoutSizeFitting(
            targetSize,
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel
        )
        return layoutAttributes
    }
}*/


import UIKit

class AddressCardCell: UICollectionViewCell {
    
    private let addressCardView = AddressCardView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupCell() {
        contentView.backgroundColor = .clear
        backgroundColor = .clear
        
        addressCardView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(addressCardView)
        
        NSLayoutConstraint.activate([
            addressCardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            addressCardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            addressCardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            addressCardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])
    }
    
    // ✅ ADD THIS METHOD
    func configure(with address: AddressModel) {
        addressCardView.configure(with: address)
    }
    
    override func preferredLayoutAttributesFitting(_ layoutAttributes: UICollectionViewLayoutAttributes) -> UICollectionViewLayoutAttributes {
        let targetSize = CGSize(width: layoutAttributes.frame.width, height: 0)
        layoutAttributes.frame.size = contentView.systemLayoutSizeFitting(
            targetSize,
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel
        )
        return layoutAttributes
    }
}
