//
//  Colors.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 16/10/2023.
//

import Foundation
import UIKit

extension UIColor {
    convenience init(hex: UInt32) {
        let red = CGFloat((hex & 0xFF0000) >> 16) / 255.0
        let green = CGFloat((hex & 0x00FF00) >> 8) / 255.0
        let blue = CGFloat(hex & 0x0000FF) / 255.0
        self.init(red: red, green: green, blue: blue, alpha: 1.0)
    }
}

/**
        Minimalist palette: one neutral scale + a single ink accent.
        Color is only used to carry meaning (positive / negative variation),
        never as decoration.
 **/
struct AppColors {
    /// App background. Slightly off-white so that surfaces can float on top of it.
    static let canvas = UIColor(hex: 0xF7F7F8)
    /// Cards, cells, navigation and tab bars.
    static let surface = UIColor(hex: 0xFFFFFF)
    /// Primary text and icons.
    static let ink = UIColor(hex: 0x0E0E10)
    /// Supporting text.
    static let inkSecondary = UIColor(hex: 0x6E6E73)
    /// Hints, placeholders and inactive icons.
    static let inkTertiary = UIColor(hex: 0xA1A1A6)
    /// Hairline borders and dividers.
    static let separator = UIColor(hex: 0xE6E6E9)
    /// Interactive elements (primary button, selected tab).
    static let accent = UIColor(hex: 0x0E0E10)
    /// Filled background for low emphasis / secondary actions.
    static let accentSoft = UIColor(hex: 0xF0F0F2)
    static let positive = UIColor(hex: 0x1E7A4D)
    static let negative = UIColor(hex: 0xB3382C)
}

/// 4 pt spacing scale, the only vertical / horizontal rhythm used across the app.
struct AppSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 24
    static let xxl: CGFloat = 32
}

struct AppRadius {
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
}

struct AppLayout {
    /// True 1 px line, independent of the screen scale.
    static let hairline: CGFloat = 1.0 / UIScreen.main.scale
    /// Horizontal margin shared by every screen.
    static let screenMargin: CGFloat = 20
}
