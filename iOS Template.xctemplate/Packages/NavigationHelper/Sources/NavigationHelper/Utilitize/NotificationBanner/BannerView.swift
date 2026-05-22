//
//  BannerView.swift
//
//
//  Created by Eren Bayrak on 2024-03-15.
//

import UIKit

public class BannerView: UIView {
    private let messageLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.textAlignment = .left
        label.font = UIFont(name: "Inter", size: 14)
        label.textColor = UIColor(red: 180 / 255, green: 42 / 255, blue: 27 / 255, alpha: 1)
        return label
    }()

    private let warningIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "exclamationmark.bubble.circle")
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private let backgroundView: UIView = {
        let view = UIView()
        view.layer.borderColor = UIColor(red: 242 / 255, green: 151 / 255, blue: 119 / 255, alpha: 1).cgColor
        view.layer.borderWidth = 1
        view.layer.cornerRadius = 8
        view.backgroundColor = UIColor(red: 246 / 255, green: 186 / 255, blue: 165 / 255, alpha: 1)
        return view
    }()

    var warningImage: UIImage? {
        switch status {
        case .None:
            UIImage(systemName: "exclamationmark.bubble")?
                .withRenderingMode(.alwaysTemplate)
                .withTintColor(textColor)
        case .Warning:
            UIImage(systemName: "exclamationmark.circle")?
                .withRenderingMode(.alwaysTemplate)
                .withTintColor(textColor)
        case .Success:
            UIImage(systemName: "checkmark.circle")?
                .withRenderingMode(.alwaysTemplate)
                .withTintColor(textColor)
        case .Error:
            UIImage(systemName: "xmark.circle")?
                .withRenderingMode(.alwaysTemplate)
                .withTintColor(textColor)
        }
    }

    var borderColor: CGColor {
        switch status {
        case .None:
            UIColor.clear.cgColor
        case .Warning:
            UIColor.clear.cgColor
        case .Success:
            UIColor.clear.cgColor
        case .Error:
            UIColor.clear.cgColor
        }
    }

    var textColor: UIColor {
        switch status {
        case .None:
            UIColor.label
        case .Warning:
            UIColor.label
        case .Success:
            UIColor.label
        case .Error:
            UIColor.label
        }
    }
    
    var iconColor: UIColor {
        switch status {
        case .None:
            UIColor.systemGray
        case .Warning:
            UIColor.systemYellow
        case .Success:
            UIColor.systemGreen
        case .Error:
            UIColor.init(red: 202 / 255, green: 11 / 255, blue: 15 / 255, alpha: 1)
        }
    }

    var background: UIColor {
        switch status {
        case .None:
            UIColor.systemGray6
        case .Warning:
            UIColor.systemYellow.withAlphaComponent(0.1)
        case .Success:
            UIColor.init(red: 235 / 255, green: 251 / 255, blue: 238 / 255, alpha: 1)
        case .Error:
            UIColor.init(red: 255 / 255, green: 227 / 255, blue: 227 / 255, alpha: 1)
        }
    }

    var stackView: UIStackView!
    let message: String
    let topInset: CGFloat
    var status: ToastStatus

    public init(message: String, topInset: CGFloat?, status: ToastStatus) {
        self.message = message
        self.status = status
        self.topInset = topInset ?? 20
        super.init(frame: .zero)
        setupViews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError()
    }

    private func setupViews() {
        warningIcon.image = warningImage
        warningIcon.tintColor = iconColor

        stackView = UIStackView(arrangedSubviews: [warningIcon, messageLabel])
        stackView.alignment = .center
        stackView.axis = .horizontal
        stackView.spacing = 8

        messageLabel.text = message

        backgroundView.layer.borderColor = borderColor
        backgroundView.backgroundColor = background
        messageLabel.textColor = textColor

        addSubview(backgroundView)
        backgroundView.addSubview(stackView)
    }

    private func setupConstraints() {
        stackView.translatesAutoresizingMaskIntoConstraints = false
        warningIcon.translatesAutoresizingMaskIntoConstraints = false
        backgroundView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            warningIcon.widthAnchor.constraint(equalToConstant: 24),
            warningIcon.heightAnchor.constraint(equalToConstant: 24),

            backgroundView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            backgroundView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),
            backgroundView.topAnchor.constraint(equalTo: topAnchor, constant: topInset),
            backgroundView.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -8),
            backgroundView.heightAnchor.constraint(greaterThanOrEqualToConstant: 56),

            stackView.leadingAnchor.constraint(equalTo: backgroundView.leadingAnchor, constant: 8),
            stackView.trailingAnchor.constraint(equalTo: backgroundView.trailingAnchor, constant: -8),
            stackView.topAnchor.constraint(equalTo: backgroundView.topAnchor, constant: 8),
            stackView.bottomAnchor.constraint(equalTo: backgroundView.bottomAnchor, constant: -8),
        ])
    }
}
