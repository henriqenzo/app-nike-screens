//
//  SceneDelegate.swift
//  Nike
//
//  Created by Enzo Henrique Botelho Romão on 20/05/26.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        let window = UIWindow(windowScene: windowScene)
        
        let navigationController = UINavigationController(rootViewController: MenuViewController())
        window.rootViewController = navigationController
        
        self.window = window
        window.makeKeyAndVisible()
    }

}

