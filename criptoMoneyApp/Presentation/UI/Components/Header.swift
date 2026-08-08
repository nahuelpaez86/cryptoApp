//
//  Header.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 19/10/2023.
//
import UIKit

class Header : UIView {

    lazy var titleLabel : UILabel = {
       let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Bienvenido!"
        label.font = UIFont.systemFont(ofSize: 28.0, weight: .bold)
        label.textColor = AppColors.ink
        return label
    }()

    lazy var subTitleLabel : UILabel = {
       let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Hola ! Nahuel"
        label.font = UIFont.systemFont(ofSize: 15.0, weight: .regular)
        label.textColor = AppColors.inkSecondary
        return label
    }()

    lazy var stack:UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = AppSpacing.xs
        return stackView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setName(_ name: String) {
        let text = "Hola! \(name)"
        subTitleLabel.text = text
    }

    private func configUI() {
       self.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: AppLayout.screenMargin),
            stack.trailingAnchor.constraint(lessThanOrEqualTo: self.trailingAnchor, constant: -AppLayout.screenMargin),
            self.heightAnchor.constraint(equalToConstant: 96)
        ])
        setStack()
    }

    private func setStack() {
        stack.addArrangedSubview(titleLabel)
        stack.addArrangedSubview(subTitleLabel)
    }

}
