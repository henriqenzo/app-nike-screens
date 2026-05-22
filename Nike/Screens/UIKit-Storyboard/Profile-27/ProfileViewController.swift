//
//  ProfileViewController.swift
//  Nike-SwiftUI
//
//  Created by Enzo Henrique Botelho Romão on 17/05/26.
//

import UIKit

class ProfileViewController: UIViewController {

    @IBOutlet weak var buyItAgainButton: UIButton!
     
    override func viewDidLoad() {
        super.viewDidLoad()

        setupButtonBorder()
    }
    
    private func setupButtonBorder() {
        buyItAgainButton.layer.borderColor = UIColor.lightGray.cgColor
    }

    @IBAction func backButtonTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}
