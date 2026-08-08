//
//  AppTabNavigator.swift
//  criptoMoneyApp
//
//  Created by Nahuel Paez on 18/10/2023.
//

import Foundation
import UIKit


import UIKit

class CustomTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setStyle()
    }

    private func setStyle() {
        tabBar.tintColor = AppColors.accent
        tabBar.unselectedItemTintColor = AppColors.inkTertiary
        setTabAppearance()
    }

    /// Opaque surface plus the system hairline: the hand made divider is no longer needed.
    private func setTabAppearance() {
        let tabBarAppearance = UITabBarAppearance()
        tabBarAppearance.configureWithOpaqueBackground()
        tabBarAppearance.backgroundColor = AppColors.surface
        tabBarAppearance.shadowColor = AppColors.separator

        let itemAppearance = tabBarAppearance.stackedLayoutAppearance
        itemAppearance.normal.iconColor = AppColors.inkTertiary
        itemAppearance.normal.titleTextAttributes = [
            .foregroundColor: AppColors.inkTertiary,
            .font: UIFont.systemFont(ofSize: 11, weight: .medium)]
        itemAppearance.selected.iconColor = AppColors.accent
        itemAppearance.selected.titleTextAttributes = [
            .foregroundColor: AppColors.accent,
            .font: UIFont.systemFont(ofSize: 11, weight: .semibold)]

        self.tabBar.standardAppearance = tabBarAppearance
        self.tabBar.scrollEdgeAppearance = tabBarAppearance
    }
}

class TabBarControllerBuild {
    
   static func setupCustomTabBarController() -> CustomTabBarController {
        let homeVc = homeVCBuild()
        let favVc = favVCBuild()
       
        let tabBarController = CustomTabBarController()
        tabBarController.viewControllers = [homeVc,favVc]
        return tabBarController
    }
    
    private static func homeVCBuild() -> UIViewController{
        let homeViewController = HomeViewControllerFactory.build()
        homeViewController.tabBarItem.title = "Inicio"
        homeViewController.tabBarItem.image = UIImage(systemName: "house")
        homeViewController.tabBarItem.selectedImage = UIImage(systemName: "house.fill")
        return homeViewController
    }
    
    private static func favVCBuild()-> UIViewController {
        let favViewController = FavoriteCryptocurrenciesViewControllerFactory.build()
        favViewController.tabBarItem.title = "Favorites"
        favViewController.tabBarItem.image = UIImage(systemName: "star")
        favViewController.tabBarItem.selectedImage = UIImage(systemName: "star.fill")
        
        return favViewController
    }
}
