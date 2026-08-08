//
//  LoginViewController.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 16/10/2023.
//

import Foundation
import UIKit

class LoginViewController: UIViewController {

    lazy var titleLabel = TitleLabel(text: "criptoMoney", style: .primary, type: .largeTitle)

    lazy var subtitleLabel = TitleLabel(text: "Segui el precio de tus monedas.",
                                        style: .secondary,
                                        type: .subtitle)

    lazy var userNameField: InputTextFieldPrimary = {
       let textField = InputTextFieldPrimary(.text, "Nombre")
       textField.translatesAutoresizingMaskIntoConstraints = false
       return textField
    }()

    lazy var buttonAction: ButtonComponent = {
        let button = ButtonComponent(.primary, "Ingresar")
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setCallbackAction { self.callbackButton() }
        return button
    }()

    lazy var stackField : UIStackView = {
       let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = AppSpacing.md
        return stackView
    }()

    private var viewModel = LoginViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        setView()
        view.backgroundColor = AppColors.canvas
    }

    private func setView() {
        setStackView()
        setFieldsInStack()
    }

    private func setStackView() {
        view.addSubview(stackField)
        let safeArea = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            stackField.leadingAnchor.constraint(equalTo:  safeArea.leadingAnchor,constant: AppLayout.screenMargin),
            stackField.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor,constant: -AppLayout.screenMargin),
            stackField.centerYAnchor.constraint(equalTo:  safeArea.centerYAnchor)
        ])
    }

    /// Title block breathes above the form: extra space is the only separator.
    private func setFieldsInStack() {
        stackField.addArrangedSubview(titleLabel)
        stackField.addArrangedSubview(subtitleLabel)
        stackField.addArrangedSubview(userNameField)
        stackField.addArrangedSubview(buttonAction)
        stackField.setCustomSpacing(AppSpacing.xs, after: titleLabel)
        stackField.setCustomSpacing(AppSpacing.xxl, after: subtitleLabel)
    }

    func callbackButton() {
        if let name = userNameField.getText(), !name.isEmpty {
            viewModel.setUserName(name)
            navigate()
        }
    }

    private func navigate() {
        let tab = TabBarControllerBuild.setupCustomTabBarController()
        navigationController?.pushViewController(tab, animated: true)
    }
}
