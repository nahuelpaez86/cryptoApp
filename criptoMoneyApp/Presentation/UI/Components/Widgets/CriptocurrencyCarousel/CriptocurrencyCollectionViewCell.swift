//
//  CriptoCarosuelCollectionViewCell.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 20/10/2023.
//

import Foundation
import UIKit

class CriptocurrencyCollectionViewCell: UICollectionViewCell {

    lazy var nameLabel = TitleLabel(text: "Bitcoin",style: .primary, type: .title2)
    lazy var acronymLabel = TitleLabel(text: "BTC",style: .tertiary, type: .caption)
    lazy var priceLabel = TitleLabel(text: "$2023.3023",style: .primary, type: .numeric)
    lazy var percentageLabel = TitleLabel(text: "-20%",style: .secondary, type: .caption)
    lazy var icon = IconImage(dimensions: Dimensions(width: 32.0, height: 32.0),cornerRadius: 16)

    private lazy var stackNameAndAcronym = VerticalStackView(subviews: [nameLabel,acronymLabel],
                                                             spacing: AppSpacing.xs / 2)

    private lazy var stackTop = HorizontalStackView(subviews: [icon,stackNameAndAcronym],
                                                    spacing: AppSpacing.sm,
                                                    alignment: .center,distribution: .fill)

    private lazy var stackBotttom = VerticalStackView(subviews: [priceLabel,percentageLabel],
                                                      spacing: AppSpacing.xs / 2,
                                                      alignment: .leading,distribution: .fill)

    private lazy var stack = VerticalStackView(subviews: [stackTop,stackBotttom],
                                               spacing: AppSpacing.md,
                                               alignment: .leading,distribution: .equalSpacing)

    override init(frame: CGRect) {
        super.init(frame: frame)
        setView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// White card with a hairline border: depth comes from the border, not from a shadow.
    private func setView() {
        contentView.backgroundColor = AppColors.surface
        contentView.layer.cornerRadius = AppRadius.lg
        contentView.layer.borderWidth = AppLayout.hairline
        contentView.layer.borderColor = AppColors.separator.cgColor
        contentView.layer.masksToBounds = true
        contentView.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: contentView.topAnchor,constant: AppSpacing.lg),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor,constant: -AppSpacing.lg),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor,constant: AppSpacing.lg),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor,constant: -AppSpacing.lg)
        ])
    }


}
extension CriptocurrencyCollectionViewCell {
    static var identifier: String { "CriptoCollectionViewCell" }

    // build Cell in collectionView
    static func buildIn(_ collection: UICollectionView, indexPath: IndexPath, data: CryptoPresentableItem) -> Self {
        let cell = collection.dequeueReusableCell(withReuseIdentifier: self.identifier, for: indexPath) as? Self
        cell?.nameLabel.text = data.name
        cell?.acronymLabel.text = data.symbol.uppercased()
        UIImage.downloadImage(fromURL: data.image,{ image in cell?.icon.image = image })
        cell?.priceLabel.text = data.currentPrice
        cell?.percentageLabel.text = data.totalVolume
        return cell ?? Self()
    }
}
