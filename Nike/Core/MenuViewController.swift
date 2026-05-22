//
//  MenuViewController.swift
//  Nike-SwiftUI
//
//  Created by Enzo Henrique Botelho Romão on 15/05/26.
//

import UIKit
import SwiftUI

class MenuViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }

    private func setupUI() {
        view.backgroundColor = .white
        title = "Menu Principal"
        
        let shopButton = createMenuButton(title: "Tela Shop 8", color: .systemBlue, action: #selector(didTapShop))
        let profileButton = createMenuButton(title: "Tela Profile 27", color: .systemGreen, action: #selector(didTapProfile))
        let signUpButton = createMenuButton(title: "Tela SignUp 10", color: .systemOrange, action: #selector(didTapSignUp))
        
        let stackView = UIStackView(arrangedSubviews: [shopButton, profileButton, signUpButton])
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.distribution = .fillEqually
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.widthAnchor.constraint(equalTo: view.widthAnchor, constant: -80),
            stackView.heightAnchor.constraint(equalToConstant: 200)
        ])
    }

    private func createMenuButton(title: String, color: UIColor, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .bold)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = color
        button.layer.cornerRadius = 12
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }

    @objc private func didTapShop() {
        let shopView = ShopView(onDismiss: { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        })
        
        let hostingController = UIHostingController(rootView: shopView)
        navigationController?.setNavigationBarHidden(true, animated: true)
        navigationController?.pushViewController(hostingController, animated: true)
    }

    @objc private func didTapProfile() {
        let storyboard = UIStoryboard(name: "Profile", bundle: nil)
        let profileVC = storyboard.instantiateViewController(withIdentifier: "ProfileViewController") as! ProfileViewController
        
        navigationController?.setNavigationBarHidden(true, animated: true)
        navigationController?.pushViewController(profileVC, animated: true)
    }

    @objc private func didTapSignUp() {
        let signUpVC = SignUpViewController()
                
        navigationController?.setNavigationBarHidden(true, animated: true)
        navigationController?.pushViewController(signUpVC, animated: true)
    }
}
