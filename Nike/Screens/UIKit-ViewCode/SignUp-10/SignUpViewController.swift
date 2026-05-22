//
//  SignUpViewController.swift
//  Nike-SwiftUI
//
//  Created by Enzo Henrique Botelho Romão on 17/05/26.
//

import UIKit

class SignUpViewController: UIViewController {
    
    let signUpView = SignUpView()
    
    override func loadView() {
        view = signUpView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        signUpView.onBackButtonTapped = { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        }
    }

}
