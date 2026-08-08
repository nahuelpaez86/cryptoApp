//
//  ButtonComponent.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 16/10/2023.
//

import Foundation
import UIKit

enum ButtonComponentType {
    case primary
    case secondary
}

class ButtonComponent : UIButton {

    private var type: ButtonComponentType?
    private var name: String?
    private var buttonEvent: (() -> Void)?

    init(_ buttonType: ButtonComponentType,_ name:String ) {
        super.init(frame: .zero)
        self.type = buttonType
        self.name = name
        commonConfigure()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setCallbackAction(_ callback: @escaping (() -> Void)) {
        self.buttonEvent = callback
    }

    private func commonConfigure() {
        setTitle(name ?? "" , for: .normal)
        titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        layer.cornerRadius = AppRadius.md
        clipsToBounds = true
        heightAnchor.constraint(equalToConstant: 52).isActive = true
        addTarget(self, action: #selector(eventClick), for: .touchUpInside)
        if type == .primary {
            configurePrimary()
        } else {
            configureSecondary()
        }
    }

    @objc func eventClick() {
        if let callback = self.buttonEvent {
            callback()
        }
    }

    /// Solid ink block, no border and no shadow.
    private func configurePrimary() {
        setTitleColor(AppColors.surface, for: .normal)
        backgroundColor = AppColors.accent
    }

    /// Low emphasis: flat neutral fill, still no border.
    private func configureSecondary() {
        setTitleColor(AppColors.ink, for: .normal)
        backgroundColor = AppColors.accentSoft
    }

    override var isHighlighted: Bool {
        didSet { alpha = isHighlighted ? 0.7 : 1.0 }
    }
}
