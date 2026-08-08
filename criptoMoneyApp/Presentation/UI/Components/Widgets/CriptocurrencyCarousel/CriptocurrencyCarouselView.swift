//
//  CriptoCarousel.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 20/10/2023.
//

import Foundation
import UIKit

protocol CriptocurrencyCarouselViewDelegate:AnyObject {
   func viewAllTouch()
}

class CriptocurrencyCarouselView: UIView {

    private var collectionView : UICollectionView

    private lazy var viewAllButton: UIButton = {
        let btn = UIButton(type: .system, primaryAction: UIAction { _ in self.viewAllAction()})
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.setTitle("Ver todas", for: .normal)
        btn.titleLabel?.font = UIFont.systemFont(ofSize: 15, weight: .regular)
        btn.tintColor = AppColors.inkSecondary
        return btn
    }()

    private lazy var titleLabel = TitleLabel(text: "Ultimas favoritas", style: .primary, type: .title1)

    private lazy var viewAllHeader = HorizontalStackView(
                                              subviews: [titleLabel,viewAllButton],
                                              spacing: AppSpacing.sm,
                                              alignment: .center,
                                              distribution: .equalSpacing)

    private lazy var mainStack : UIStackView = VerticalStackView(
                                              subviews:[viewAllHeader,self.collectionView],
                                              spacing: AppSpacing.md,
                                              alignment: .fill)
    var delegate : CriptocurrencyCarouselViewDelegate?
    private var data : [CryptoPresentableItem] = []

    override init(frame: CGRect) {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: 172, height: 124)
        layout.minimumLineSpacing = AppSpacing.md
        layout.minimumInteritemSpacing = AppSpacing.md
        layout.scrollDirection = .horizontal
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        super.init(frame: frame)
        configCollection()
        setView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func updateData(_ data : [CryptoPresentableItem] ) {
        self.data = data
        DispatchQueue.main.async {
            self.collectionView.reloadData()
        }
    }

    private func configCollection() {
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(CriptocurrencyCollectionViewCell.self, forCellWithReuseIdentifier: CriptocurrencyCollectionViewCell.identifier)
    }

    private func setView() {
        addSubview(mainStack)
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        mainStack.topAnchor.constraint(equalTo: self.topAnchor, constant: AppSpacing.sm).isActive = true
        mainStack.bottomAnchor.constraint(equalTo: self.bottomAnchor).isActive = true
        mainStack.leadingAnchor.constraint(equalTo: self.leadingAnchor,constant: AppLayout.screenMargin).isActive = true
        mainStack.trailingAnchor.constraint(equalTo: self.trailingAnchor,constant: -AppLayout.screenMargin).isActive = true
        setCollectionView()
    }

    /// Transparent collection so the cards read as the only objects on the canvas.
    private func setCollectionView() {
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.clipsToBounds = false
        collectionView.heightAnchor.constraint(equalToConstant: 124).isActive = true
    }

    private func viewAllAction() {
        self.delegate?.viewAllTouch()
    }
}

extension CriptocurrencyCarouselView: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return data.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        return CriptocurrencyCollectionViewCell.buildIn(collectionView, indexPath: indexPath, data: data[indexPath.item])
    }
}
