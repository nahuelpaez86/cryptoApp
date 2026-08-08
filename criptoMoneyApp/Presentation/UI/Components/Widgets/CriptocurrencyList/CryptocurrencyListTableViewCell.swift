//
//  CryptocurrencyListTableViewCell.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 05/11/2023.
//

import UIKit

class CryptocurrencyListTableViewCell: UITableViewCell {
    lazy var nameLabel = TitleLabel(text: "",style: .primary, type: .title2)
    lazy var acronymLabel = TitleLabel(text: "",style: .tertiary, type: .caption)
    lazy var priceLabel = TitleLabel(text: "",style: .primary, type: .numeric)
    lazy var percentageLabel = TitleLabel(text: "",style: .secondary, type: .caption)
    lazy var icon = IconImage(dimensions: Dimensions(width: 36.0, height: 36.0),cornerRadius: 18)

    private lazy var stackNameAndAcronym = VerticalStackView(subviews: [nameLabel,acronymLabel],
                                                             spacing: AppSpacing.xs / 2)

    private lazy var stackLeft = HorizontalStackView(subviews: [icon,stackNameAndAcronym],
                                                     spacing: AppSpacing.md,
                                                     alignment: .center,
                                                     distribution: .fill)

    private lazy var stackRight = VerticalStackView(subviews: [priceLabel,percentageLabel],
                                                    spacing: AppSpacing.xs / 2,
                                                    alignment: .trailing,
                                                    distribution: .fill)

    private lazy var stackMain = HorizontalStackView(subviews: [stackLeft,stackRight],
                                                 spacing: AppSpacing.md,
                                                 alignment: .center,
                                                 distribution: .equalSpacing)
    var heartButtonAction: (() -> Void)?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// Flat row: no card, no radius. Rows are told apart by the table hairline only.
    private func setView() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        selectionStyle = .none
        contentView.addSubview(stackMain)
        NSLayoutConstraint.activate([
            stackMain.topAnchor.constraint(equalTo: contentView.topAnchor,constant: AppSpacing.md),
            stackMain.bottomAnchor.constraint(equalTo: contentView.bottomAnchor,constant: -AppSpacing.md),
            stackMain.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            stackMain.trailingAnchor.constraint(equalTo: contentView.trailingAnchor)
        ])
    }

}

extension CryptocurrencyListTableViewCell {
    static var identifier: String { "CryptocurrencyCell" }

    // build Cell in TableView.
    static func buildIn(_ tableView: UITableView, indexPath: IndexPath, data: CryptoPresentableItem) -> Self {
        let cell = tableView.dequeueReusableCell(withIdentifier: self.identifier, for: indexPath) as? Self
        cell?.nameLabel.text = data.name
        cell?.acronymLabel.text = data.symbol.uppercased()
        UIImage.downloadImage(fromURL: data.image,{ image in cell?.icon.image = image })
        cell?.priceLabel.text = data.currentPrice
        cell?.percentageLabel.text = data.totalVolume
        return cell ?? Self()
    }
}
