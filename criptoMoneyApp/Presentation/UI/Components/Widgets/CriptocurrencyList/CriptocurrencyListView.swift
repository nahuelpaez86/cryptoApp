//
//  CriptoListView.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 01/11/2023.
//

import Foundation
import UIKit

protocol CriptocurrencyListViewDelegate :AnyObject {
    func touchInDetail(of crypto:CryptoPresentableItem)
}

class CriptocurrencyListView : UIView {
    private var tableView: UITableView = UITableView()
    private var titleLabel = TitleLabel(text: "", style: .primary, type: .title1)
    private var data : [CryptoPresentableItem] = []
    var delegate :CriptocurrencyListViewDelegate?

    override init(frame: CGRect) {
        super.init(frame: frame)
        configTableView()
        setView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func updateData(_ data: [CryptoPresentableItem]) {
        self.data = data
        DispatchQueue.main.async {
            self.tableView.reloadData()
        }
    }

    func setTitleLabel(_ label:String) {
        titleLabel.text = label
    }

    /// Plain list: transparent background, inset hairlines, fixed row rhythm.
    private func configTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(CryptocurrencyListTableViewCell.self, forCellReuseIdentifier: "CryptocurrencyCell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .singleLine
        tableView.separatorColor = AppColors.separator
        tableView.separatorInset = UIEdgeInsets(top: 0, left: 48, bottom: 0, right: 0)
        tableView.rowHeight = 64
        tableView.showsVerticalScrollIndicator = false
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: AppSpacing.lg, right: 0)
    }

    private func setView() {
        self.addSubview(titleLabel)
        self.addSubview(tableView)
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: self.topAnchor,constant: AppSpacing.sm),
            titleLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor,constant: AppLayout.screenMargin),
            tableView.topAnchor.constraint(equalTo: self.titleLabel.bottomAnchor,constant: AppSpacing.md),
            tableView.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: self.leadingAnchor,constant: AppLayout.screenMargin),
            tableView.trailingAnchor.constraint(equalTo: self.trailingAnchor,constant: -AppLayout.screenMargin)
        ])
    }
}

extension CriptocurrencyListView : UITableViewDataSource , UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        return CryptocurrencyListTableViewCell.buildIn(tableView, indexPath: indexPath, data: data[indexPath.row])
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let index = indexPath.row
        delegate?.touchInDetail(of: data[index])
    }
}
