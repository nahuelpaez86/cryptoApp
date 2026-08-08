//
//  TitleLabel.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 21/10/2023.
//

import UIKit

enum TextStyle {
    case primary
    case secondary
    case tertiary
    case accent
    case positive
    case negative

    var color: UIColor {
        switch self {
        case .primary:
            return AppColors.ink
        case .secondary:
            return AppColors.inkSecondary
        case .tertiary:
            return AppColors.inkTertiary
        case .accent:
            return AppColors.accent
        case .positive:
            return AppColors.positive
        case .negative:
            return AppColors.negative
        }
    }

}

/**
        Type scale. Sizes and weights are the only hierarchy signal,
        the palette stays neutral.
 **/
enum FontType {
    case largeTitle
    case title1
    case title2
    case subtitle
    case caption
    /// Monospaced digits, so prices do not jitter while they refresh.
    case numeric
    case numericLarge

    var font: UIFont {
        switch self {
        case .largeTitle:
            return UIFont.systemFont(ofSize: 28.0, weight: .bold)
        case .title1:
            return UIFont.systemFont(ofSize: 20.0, weight: .semibold)
        case .title2:
            return UIFont.systemFont(ofSize: 17.0, weight: .semibold)
        case .subtitle:
            return UIFont.systemFont(ofSize: 15.0, weight: .regular)
        case .caption:
            return UIFont.systemFont(ofSize: 13.0, weight: .regular)
        case .numeric:
            return UIFont.monospacedDigitSystemFont(ofSize: 15.0, weight: .semibold)
        case .numericLarge:
            return UIFont.monospacedDigitSystemFont(ofSize: 26.0, weight: .semibold)
        }
    }

}


class TitleLabel: UILabel {

    init(text: String = "", style: TextStyle = .secondary , type: FontType = .title1) {
        super.init(frame: .zero)
        self.text = text
        self.numberOfLines = 0
        self.textColor = style.color
        self.font = type.font
        self.translatesAutoresizingMaskIntoConstraints = false
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}
