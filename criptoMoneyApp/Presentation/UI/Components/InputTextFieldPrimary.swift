//
//  InputTextFieldPrimary.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 16/10/2023.
//

import Foundation
import UIKit

enum InputType {
    case text
    case password
}

class InputTextFieldPrimary: UIView {
    private let textField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.borderStyle = .none
        textField.textColor = AppColors.ink
        textField.tintColor = AppColors.ink
        textField.font = UIFont.systemFont(ofSize: 16)
        return textField
    }()

    private lazy var toggleButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(UIImage(systemName: "eye"), for: .normal)
        button.setImage(UIImage(systemName: "eye.slash"), for: .selected)
        button.tintColor = AppColors.inkTertiary
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(togglePasswordVisibility), for: .touchUpInside)
        return button
    }()

    private var placeHolder: String?
    private var inputType: InputType? = .text
    var textChangedCallback: ((String) -> Void)?


    init(_ inputType: InputType,_ placeholder:String ) {
        super.init(frame: .zero)
        self.inputType = inputType
        self.placeHolder = placeholder
        configure()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configure(){
        setAppearance()
        configureForInputType()
    }

    /// Flat field: neutral fill, hairline border, no inner shadow.
    private func setAppearance() {
        backgroundColor = AppColors.surface
        layer.cornerRadius = AppRadius.md
        layer.borderWidth = AppLayout.hairline
        layer.borderColor = AppColors.separator.cgColor
        heightAnchor.constraint(equalToConstant: 52).isActive = true
    }

    private func configureForInputType() {
        if inputType == .text {
            setTextInput()
        } else {
            setPasswordInput()
        }
    }

    private func setPasswordInput(){
        setTextField(hasToggle: true)
        setButton()
        textField.isSecureTextEntry = true
        setPlaceholder()
    }

    private func setTextInput() {
        setTextField(hasToggle: false)
        textField.isSecureTextEntry = false
        setPlaceholder()
    }

    private func setPlaceholder() {
        textField.attributedPlaceholder = NSAttributedString(
            string: placeHolder ?? "",
            attributes: [.foregroundColor: AppColors.inkTertiary,
                         .font: UIFont.systemFont(ofSize: 16)])
    }

    private func setTextField(hasToggle: Bool) {
        self.addSubview(textField)
        NSLayoutConstraint.activate([
            textField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: AppSpacing.lg),
            textField.topAnchor.constraint(equalTo: topAnchor),
            textField.bottomAnchor.constraint(equalTo: bottomAnchor)])

        if !hasToggle {
            textField.trailingAnchor.constraint(equalTo: trailingAnchor,
                                                constant: -AppSpacing.lg).isActive = true
        }
    }

    private func setButton() {
        self.addSubview(toggleButton)
        NSLayoutConstraint.activate([
            toggleButton.leadingAnchor.constraint(equalTo: textField.trailingAnchor, constant: AppSpacing.sm),
            toggleButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -AppSpacing.lg),
            toggleButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            toggleButton.widthAnchor.constraint(equalToConstant: 22),
            toggleButton.heightAnchor.constraint(equalToConstant: 22)
        ])
    }

    func getText() -> String? {
        return textField.text
    }

    @objc private func togglePasswordVisibility() {
        if inputType == .password {
            textField.isSecureTextEntry = !textField.isSecureTextEntry
            toggleButton.isSelected = !textField.isSecureTextEntry
        }
    }
}
