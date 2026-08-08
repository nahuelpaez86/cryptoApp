//
//  StackViewCellCryptocurrency.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 03/12/2023.
//
import UIKit

class StackViewCellCryptocurrency : UIView {
    private var titleLabel: TitleLabel
    private var descriptionLabel: TitleLabel
    private var verticalStack: VerticalStackView

    init(frame: CGRect,_ title:String ,_ description:String) {
        titleLabel = TitleLabel(text: title, style: .secondary, type: .caption)
        descriptionLabel = TitleLabel(text: description, style: .primary, type: .numeric)
        verticalStack = VerticalStackView(subviews: [titleLabel, descriptionLabel],spacing: AppSpacing.xs)

        super.init(frame: frame)
        setView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setData(_ title:String ,_ description: String ) {
        self.titleLabel.text = title
        self.descriptionLabel.text = description
    }

    private func setView() {
        self.addSubview(verticalStack)
        NSLayoutConstraint.activate([
            self.heightAnchor.constraint(equalToConstant: 68),
            verticalStack.leadingAnchor.constraint(equalTo: self.leadingAnchor,constant: AppSpacing.lg),
            verticalStack.trailingAnchor.constraint(lessThanOrEqualTo: self.trailingAnchor,constant: -AppSpacing.lg),
            verticalStack.centerYAnchor.constraint(equalTo: self.centerYAnchor)
        ])
        self.setAppearance()
    }

    /// Card without shadow: white surface plus a hairline border.
    private func setAppearance() {
        self.backgroundColor = AppColors.surface
        self.layer.cornerRadius = AppRadius.md
        self.layer.borderWidth = AppLayout.hairline
        self.layer.borderColor = AppColors.separator.cgColor
    }
}
