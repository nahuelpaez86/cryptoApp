//
//  ErrorViewController.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 30/12/2023.
//
import UIKit

class ErrorViewController: BaseViewController {
    lazy var imageView : UIImageView = {
      let image = UIImageView()
      image.translatesAutoresizingMaskIntoConstraints = false
      image.contentMode = .scaleAspectFit
      image.tintColor = AppColors.inkTertiary
      return image
    }()

    lazy var titleLabel : TitleLabel = TitleLabel(text: "Ha ocurrido un error",
                                                  style: .primary,
                                                  type: .title1)
    lazy var descriptionLabel : TitleLabel = TitleLabel(text: "Intente mas tarde.",
                                                        style: .secondary,
                                                        type: .subtitle)

    lazy var buttonAction: ButtonComponent = {
        let button = ButtonComponent(.primary, "Reintentar")
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 180).isActive = true
        button.setCallbackAction { self.callbackButton() }
        return button
    }()

    lazy var stack : UIStackView = {
        let vStack = UIStackView()
        vStack.translatesAutoresizingMaskIntoConstraints = false
        vStack.spacing = AppSpacing.sm
        vStack.alignment = .center
        vStack.axis = .vertical
        return vStack
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setView()
        view.backgroundColor = AppColors.canvas
    }

    private func setView() {
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: AppLayout.screenMargin),
            stack.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -AppLayout.screenMargin)
        ])
        setImageView()
        setStack()
    }

    private func setImageView() {
        let configuration = UIImage.SymbolConfiguration(pointSize: 40, weight: .light)
        imageView.image = UIImage(systemName: "exclamationmark.circle", withConfiguration: configuration)
        imageView.heightAnchor.constraint(equalToConstant: 48).isActive = true
        imageView.widthAnchor.constraint(equalToConstant: 48).isActive = true
    }

    /// Icon, message and a single action, separated only by whitespace.
    private func setStack() {
        stack.addArrangedSubview(imageView)
        stack.addArrangedSubview(titleLabel)
        stack.addArrangedSubview(descriptionLabel)
        stack.addArrangedSubview(buttonAction)
        stack.setCustomSpacing(AppSpacing.lg, after: imageView)
        stack.setCustomSpacing(AppSpacing.xl, after: descriptionLabel)
    }

    private func callbackButton() {
        self.dismiss(animated: true)
    }
}
