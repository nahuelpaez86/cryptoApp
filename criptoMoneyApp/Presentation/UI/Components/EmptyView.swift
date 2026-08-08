//
//  EmptyView.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 08/12/2023.
//

import UIKit

class EmptyView :UIView {
    private let titleLabel: UILabel = {
            let label = UILabel()
            label.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
            label.textColor = AppColors.ink
            label.textAlignment = .center
            label.numberOfLines = 0
            label.translatesAutoresizingMaskIntoConstraints = false
            return label
        }()

        private let descriptionLabel: UILabel = {
            let label = UILabel()
            label.font = UIFont.systemFont(ofSize: 15)
            label.textColor = AppColors.inkSecondary
            label.textAlignment = .center
            label.numberOfLines = 0
            label.translatesAutoresizingMaskIntoConstraints = false
            return label
        }()

        private lazy var stackView: UIStackView = {
            let stackView = UIStackView(arrangedSubviews: [titleLabel, descriptionLabel])
            stackView.axis = .vertical
            stackView.alignment = .center
            stackView.spacing = AppSpacing.sm
            stackView.translatesAutoresizingMaskIntoConstraints = false
            return stackView
        }()

        // Initializer
        override init(frame: CGRect) {
            super.init(frame: frame)
            setupUI()
        }

        required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }

        private func setupUI() {
            addSubview(stackView)

            NSLayoutConstraint.activate([
                stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: AppSpacing.xl),
                stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -AppSpacing.xl),
                stackView.topAnchor.constraint(equalTo: topAnchor, constant: AppSpacing.xl),
                stackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -AppSpacing.xl),
            ])
        }

        // Public method to set data
        func setData(title: String, description: String) {
            titleLabel.text = title
            descriptionLabel.text = description
        }
}
