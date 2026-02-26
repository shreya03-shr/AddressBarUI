//
//  AddressCardView.swift
//  practice UI
//
//  Created by Shreya Rangappagari on 25/02/26.
//

import UIKit

// PaddingLabel
class PaddingLabel: UILabel {
    var insets = UIEdgeInsets(top: 4, left: 10, bottom: 4, right: 10)
    override func drawText(in rect: CGRect) {
        super.drawText(in: rect.inset(by: insets))
    }
    override var intrinsicContentSize: CGSize {
        let s = super.intrinsicContentSize
        return CGSize(width: s.width + insets.left + insets.right,
                      height: s.height + insets.top + insets.bottom)
    }
}

final class AddressCardView: UIView {

    private let cardView = UIView()
    private let titleLabel = UILabel()
    private let chevronImage = UIImageView(image: UIImage(systemName: "chevron.right"))
    private let addressLabel = UILabel()
    private let nameIcon = UIImageView()
    private let nameLabel = UILabel()
    private let phoneIcon = UIImageView()
    private let phoneLabel = UILabel()
    private let homeIcon = UIImageView()
    private let homeText = UILabel()
    private let separator1 = UIImageView()
    private let separator2 = UIImageView()
    private let divider = UIView()
    private let deleteButton = UIButton(type: .system)
    private let editButton = UIButton(type: .system)
    private let deliveryLabel = PaddingLabel()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCard()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with address: AddressModel) {
        titleLabel.text = address.addressLine1 ?? ""
        
        var fullAddress = ""
        if let line2 = address.addressLine2 {
            fullAddress = line2
        }
        
        if let state = address.state {
            if fullAddress.isEmpty == false {
                fullAddress += ", "
            }
            
            fullAddress += state
            
        }
        
        if let pincode = address.pincode{
            if fullAddress.isEmpty == false {
                fullAddress += " _ "
            }
            fullAddress += pincode
        }
        
        addressLabel.text = fullAddress
        
        nameLabel.text = "My name"
        phoneLabel.text = "23416715678"
        homeText.text = "My home"
        
        deliveryLabel.isHidden = true
        
    }
    
    private var hasSetupConstraints = false

    override func updateConstraints() {
        if hasSetupConstraints == false {
            setupConstraints()
            hasSetupConstraints = true
        }
        super.updateConstraints()
    }
}

private extension AddressCardView {

    func setupCard() {
        backgroundColor = .clear

        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 20
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.1
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView.layer.shadowRadius = 8
        cardView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(cardView)

        // Title Row (title + chevron in horizontal stack)
        titleLabel.text = "Ramaiah Institute of Technology, Mathikere, Karnataka,Ramaiah Institute of Technology, Mathikere, KarnatakaRamaiah Institute of Technology, Mathikere, Karnataka"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 17)
        titleLabel.numberOfLines = 0
        //titleLabel.lineBreakMode = .byWordWrapping
        titleLabel.setContentHuggingPriority(.defaultLow, for: .horizontal)
        titleLabel.setContentCompressionResistancePriority(.defaultHigh, for: .horizontal)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        chevronImage.tintColor = .black
        chevronImage.contentMode = .scaleAspectFit
        chevronImage.setContentHuggingPriority(.required, for: .horizontal)
        chevronImage.setContentCompressionResistancePriority(.required, for: .horizontal)

        let titleRowStack = UIStackView(arrangedSubviews: [titleLabel, chevronImage])
        titleRowStack.axis = .horizontal
        titleRowStack.spacing = 8
        titleRowStack.alignment = .top

        // Address
        addressLabel.text = "16 Cambridge Road, Halasuru, Bengaluru, Karnataka 560008, India, 6 Cambridge Road, Halasuru, Bengaluru, Karnataka 560008, India,6 Cambridge Road, Halasuru, Bengaluru, Karnataka 560008, India"
        addressLabel.font = UIFont.systemFont(ofSize: 14)
        addressLabel.textColor = .gray
        addressLabel.numberOfLines = 0

        let symbolConfig = UIImage.SymbolConfiguration(pointSize: 14, weight: .regular)

        // Name Row
        nameIcon.image = UIImage(systemName: "person", withConfiguration: symbolConfig)
        nameIcon.tintColor = .gray
        nameIcon.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        nameIcon.setContentCompressionResistancePriority(.defaultHigh, for: .horizontal)
        nameIcon.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            nameIcon.widthAnchor.constraint(equalToConstant: 16),
            nameIcon.heightAnchor.constraint(equalToConstant: 16)
        ])

        nameLabel.text = "My Name is Samanyu"
        nameLabel.font = UIFont.systemFont(ofSize: 14)
        nameLabel.numberOfLines = 1
        //nameLabel.lineBreakMode = .byTruncatingTail
        nameLabel.setContentCompressionResistancePriority(UILayoutPriority(800), for: .horizontal)
        nameLabel.setContentHuggingPriority(UILayoutPriority(300), for: .horizontal)

        let nameStack = UIStackView(arrangedSubviews: [nameIcon, nameLabel])
        nameStack.axis = .horizontal
        nameStack.spacing = 6
        nameStack.alignment = .center

        // Phone Row
        phoneIcon.image = UIImage(systemName: "phone", withConfiguration: symbolConfig)
        phoneIcon.tintColor = .gray
        phoneIcon.setContentHuggingPriority(UILayoutPriority(800), for: .horizontal)
        phoneIcon.setContentCompressionResistancePriority(UILayoutPriority(800), for: .horizontal)

        phoneLabel.text = "2123000008"
        phoneLabel.font = UIFont.systemFont(ofSize: 14)
        phoneLabel.numberOfLines = 1
        phoneLabel.lineBreakMode = .byTruncatingTail
        phoneLabel.setContentCompressionResistancePriority(UILayoutPriority(750), for: .horizontal)
        phoneLabel.setContentHuggingPriority(UILayoutPriority(250), for: .horizontal)

        let phoneStack = UIStackView(arrangedSubviews: [phoneIcon, phoneLabel])
        phoneStack.axis = .horizontal
        phoneStack.spacing = 6
        phoneStack.alignment = .center

        // Home Badge
        homeIcon.image = UIImage(systemName: "house.fill", withConfiguration: symbolConfig)
        homeIcon.tintColor = .black
        homeIcon.setContentHuggingPriority(UILayoutPriority(500), for: .horizontal)
        homeIcon.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)

        homeText.text = "HOME"
        homeText.font = UIFont.systemFont(ofSize: 12)
        homeText.textColor = .black
        homeText.numberOfLines = 1
        homeText.setContentHuggingPriority(UILayoutPriority(600), for: .horizontal)
        homeText.setContentCompressionResistancePriority(UILayoutPriority(200), for: .horizontal)

        let homeStack = UIStackView(arrangedSubviews: [homeIcon, homeText])
        homeStack.axis = .horizontal
        homeStack.spacing = 4
        homeStack.alignment = .center
        homeStack.layoutMargins = UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8)
        homeStack.isLayoutMarginsRelativeArrangement = true
        homeStack.backgroundColor = .systemGray5
        homeStack.layer.cornerRadius = 10
        homeStack.setContentHuggingPriority(.required, for: .horizontal)
        homeStack.setContentCompressionResistancePriority(.required, for: .horizontal)

        // Separators
        separator1.image = UIImage(systemName: "line.vertical")
        separator1.tintColor = .lightGray
        separator1.contentMode = .scaleAspectFit
        separator1.setContentHuggingPriority(.required, for: .horizontal)
        separator1.setContentCompressionResistancePriority(.required, for: .horizontal)

        separator2.image = UIImage(systemName: "line.vertical")
        separator2.tintColor = .lightGray
        separator2.contentMode = .scaleAspectFit
        separator2.setContentHuggingPriority(.required, for: .horizontal)
        separator2.setContentCompressionResistancePriority(.required, for: .horizontal)

        // Spacer
        let infoSpacer = UIView()
        infoSpacer.setContentHuggingPriority(.defaultLow, for: .horizontal)

        let infoStack = UIStackView(arrangedSubviews: [
            nameStack,
            separator1,
            phoneStack,
            separator2,
            homeStack,
            infoSpacer
        ])
        infoStack.axis = .horizontal
        infoStack.spacing = 10
        infoStack.alignment = .center

        // Divider
        divider.backgroundColor = .systemGray5

        // Action Row
        deleteButton.setTitle("Delete", for: .normal)
        deleteButton.setTitleColor(.black, for: .normal)
        deleteButton.titleLabel?.font = UIFont.systemFont(ofSize: 15, weight: .medium)

        editButton.setTitle("Edit", for: .normal)
        editButton.setTitleColor(.black, for: .normal)
        editButton.titleLabel?.font = UIFont.systemFont(ofSize: 15, weight: .medium)

        let buttonsStack = UIStackView(arrangedSubviews: [deleteButton, editButton])
        buttonsStack.axis = .horizontal
        buttonsStack.spacing = 30
        buttonsStack.alignment = .center
        buttonsStack.setContentHuggingPriority(.required, for: .horizontal)

        let deliveryLabel = PaddingLabel()
        deliveryLabel.text = "Next day delivery"
        deliveryLabel.font = UIFont.systemFont(ofSize: 13, weight: .medium)
        deliveryLabel.textColor = .systemGreen
        deliveryLabel.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.15)
        deliveryLabel.layer.cornerRadius = 12
        deliveryLabel.clipsToBounds = true
        deliveryLabel.setContentHuggingPriority(.required, for: .horizontal)

        let actionSpacer = UIView()

        let actionStack = UIStackView(arrangedSubviews: [deliveryLabel, actionSpacer, buttonsStack])
        actionStack.axis = .horizontal
        actionStack.alignment = .center

        // Main Stack
        let mainStack = UIStackView(arrangedSubviews: [
            titleRowStack,
            addressLabel,
            infoStack,
            divider,
            actionStack
        ])
        mainStack.axis = .vertical
        mainStack.spacing = 14
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        mainStack.tag = 999 // Tag to find it later

        cardView.addSubview(mainStack)
        
        }
    
       
    
    func setupConstraints() {
        guard let mainStack = cardView.viewWithTag(999) else { return }
        
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: topAnchor),
            cardView.leadingAnchor.constraint(equalTo: leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            mainStack.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            mainStack.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            mainStack.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            mainStack.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -20),
            
            divider.heightAnchor.constraint(equalToConstant: 1)
        ])
    }
    
    internal override func layoutSubviews() {
        super.layoutSubviews()
        addDottedLine(to: deleteButton)
        addDottedLine(to: editButton)
    }

    private func addDottedLine(to button: UIButton) {
    
        button.layer.sublayers?.removeAll(where: { $0 is CAShapeLayer })
        
        guard button.bounds.width > 0 else { return }
        
        let shapeLayer = CAShapeLayer()
        let path = UIBezierPath()
        let y = button.bounds.height - 2
        path.move(to: CGPoint(x: 0, y: y))
        path.addLine(to: CGPoint(x: button.bounds.width, y: y))
        shapeLayer.path = path.cgPath
        shapeLayer.strokeColor = UIColor.black.cgColor
        shapeLayer.lineWidth = 1
        shapeLayer.lineDashPattern = [3, 3]
        button.layer.addSublayer(shapeLayer)
    }
}


