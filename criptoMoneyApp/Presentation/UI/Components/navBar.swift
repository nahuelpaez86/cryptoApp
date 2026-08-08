//
//  navBar.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 18/10/2023.
//

import Foundation
import UIKit

enum typeOfIcon {
    case logout
    case back
}
protocol NavbarDelegate : AnyObject {
    func buttonLeftAction()
}

class NavBar : UIView {

    lazy var titleLabel : UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Titulo"
        label.font = UIFont.systemFont(ofSize: 17.0, weight: .semibold)
        label.textColor = AppColors.ink
        return label
    }()

    lazy var imageView:UIImageView = {
        let image = UIImageView()
        image.translatesAutoresizingMaskIntoConstraints = false
        image.contentMode = .scaleAspectFit
        image.widthAnchor.constraint(equalToConstant: 22).isActive = true
        image.heightAnchor.constraint(equalToConstant: 22).isActive = true
        return image
    }()

    lazy var buttonLeft :UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.tintColor = AppColors.ink
        button.addTarget(self, action: #selector(buttonLeftAction), for: .touchUpInside)
        return button
    }()

    /// Hairline divider instead of a bar with its own background.
    lazy var borderBottomView : UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.heightAnchor.constraint(equalToConstant: AppLayout.hairline).isActive = true
        view.backgroundColor = AppColors.separator
        return view
    }()

    lazy var stack: UIStackView = {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.spacing = AppSpacing.sm
        stack.alignment = .center
        stack.axis = .horizontal
        return stack
    }()

    weak var delegate: NavbarDelegate?

    override init(frame: CGRect) {
        super.init(frame: frame)
        config()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setTitle(_ title: String ,_ image: UIImage?) {
        if let image = image {
            imageView.image = image
            stack.addArrangedSubview(imageView)
        }
        self.titleLabel.text = title
        stack.addArrangedSubview(titleLabel)
    }

    func setLeftbutton(_ type: typeOfIcon) {
        let icon = getIcon(type: type)
        let configuration = UIImage.SymbolConfiguration(pointSize: 17, weight: .regular)
        buttonLeft.setImage(UIImage(systemName: icon, withConfiguration: configuration), for: .normal)
    }

    private func getIcon(type:typeOfIcon) -> String {
        switch type {
        case .logout : return "rectangle.portrait.and.arrow.forward"
        case .back:  return "chevron.backward"
        }
    }

    @objc func buttonLeftAction() {
        delegate?.buttonLeftAction()
    }

    private func config() {
        self.backgroundColor = .clear
        self.addSubview(stack)
        self.addSubview(buttonLeft)
        self.addSubview(borderBottomView)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            buttonLeft.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            buttonLeft.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: AppLayout.screenMargin),
            borderBottomView.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            borderBottomView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            borderBottomView.trailingAnchor.constraint(equalTo: self.trailingAnchor)
        ])
    }
}
