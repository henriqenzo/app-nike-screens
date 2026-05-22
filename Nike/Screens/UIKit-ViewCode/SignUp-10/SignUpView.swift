//
//  SignUpView.swift
//  Nike-SwiftUI
//
//  Created by Enzo Henrique Botelho Romão on 17/05/26.
//

//
//  SignUpView.swift
//  Nike-SwiftUI
//
//  Created by Enzo Henrique Botelho Romão on 17/05/26.
//

import UIKit

class SignUpView: UIView {
    
    var onBackButtonTapped: (() -> Void)?
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let mainStackView = UIStackView()
    
    private let backButton = UIButton()
    private let nikeLogo = UIImageView()
    private let titleLabel = UILabel()
    
    private let emailInfoStack = UIStackView()
    private let sendCodeLabel = UILabel()
    private let emailDetailStack = UIStackView()
    private let emailLabel = UILabel()
    private let editButton = UIButton()
    
    private let codeStack = UIStackView()
    private let codeTextField = UITextField()
    private let resendLabel = UILabel()
    
    private let nameStack = UIStackView()
    private let firstNameTextField = UITextField()
    private let surnameTextField = UITextField()
    
    private let passwordStack = UIStackView()
    private let passwordTextField = UITextField()
    private let firstRequirementLabel = UILabel()
    private let secondRequirementLabel = UILabel()
    
    private let dateStack = UIStackView()
    private let dateTextField = UITextField()
    private let rewardLabel = UILabel()
    
    private let firstCheckboxStack = UIStackView()
    private let firstCheckboxButton = UIButton()
    private let firstCheckLabel = UILabel()
    
    private let secondCheckboxStack = UIStackView()
    private let secondCheckboxButton = UIButton()
    private let secondCheckLabel = UILabel()
    
    private let signUpButton = UIButton()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemBackground
        
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        setupLayout()
        setupConstraints()
    }
    
    private func setupLayout() {
        addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(mainStackView)
        
        emailDetailStack.addArrangedSubview(emailLabel)
        emailDetailStack.addArrangedSubview(editButton)
        
        emailInfoStack.addArrangedSubview(sendCodeLabel)
        emailInfoStack.addArrangedSubview(emailDetailStack)
        
        codeStack.addArrangedSubview(codeTextField)
        codeStack.addArrangedSubview(resendLabel)
        
        nameStack.addArrangedSubview(firstNameTextField)
        nameStack.addArrangedSubview(surnameTextField)
        
        passwordStack.addArrangedSubview(passwordTextField)
        passwordStack.addArrangedSubview(firstRequirementLabel)
        passwordStack.addArrangedSubview(secondRequirementLabel)
        
        dateStack.addArrangedSubview(dateTextField)
        dateStack.addArrangedSubview(rewardLabel)
        
        firstCheckboxStack.addArrangedSubview(firstCheckboxButton)
        firstCheckboxStack.addArrangedSubview(firstCheckLabel)
        
        secondCheckboxStack.addArrangedSubview(secondCheckboxButton)
        secondCheckboxStack.addArrangedSubview(secondCheckLabel)
        
        mainStackView.addArrangedSubview(backButton)
        mainStackView.addArrangedSubview(nikeLogo)
        mainStackView.addArrangedSubview(titleLabel)
        mainStackView.addArrangedSubview(emailInfoStack)
        mainStackView.addArrangedSubview(codeStack)
        mainStackView.addArrangedSubview(nameStack)
        mainStackView.addArrangedSubview(passwordStack)
        mainStackView.addArrangedSubview(dateStack)
        mainStackView.addArrangedSubview(firstCheckboxStack)
        mainStackView.addArrangedSubview(secondCheckboxStack)
        
        let spacer = UIView()
        mainStackView.addArrangedSubview(spacer)
        mainStackView.addArrangedSubview(signUpButton)
        
        let allViews: [UIView] = [
            scrollView, contentView, mainStackView, backButton, nikeLogo, titleLabel,
            emailInfoStack, emailDetailStack, emailLabel, editButton, sendCodeLabel,
            codeStack, codeTextField, resendLabel, nameStack, firstNameTextField,
            surnameTextField, passwordStack, passwordTextField, firstRequirementLabel,
            secondRequirementLabel, dateStack, dateTextField, rewardLabel,
            firstCheckboxStack, firstCheckboxButton, firstCheckLabel,
            secondCheckboxStack, secondCheckboxButton, secondCheckLabel, signUpButton, spacer
        ]
        
        allViews.forEach { $0.translatesAutoresizingMaskIntoConstraints = false }
        
        mainStackView.axis = .vertical
        mainStackView.spacing = 20
        mainStackView.distribution = .fill
        
        emailInfoStack.axis = .vertical
        emailInfoStack.spacing = 4
        
        emailDetailStack.axis = .horizontal
        emailDetailStack.spacing = 6
        emailDetailStack.alignment = .leading
        
        codeStack.axis = .vertical
        codeStack.spacing = 6
        
        nameStack.axis = .horizontal
        nameStack.spacing = 14
        nameStack.distribution = .fillEqually
        
        passwordStack.axis = .vertical
        passwordStack.spacing = 6
        
        dateStack.axis = .vertical
        dateStack.spacing = 6
        
        firstCheckboxStack.axis = .horizontal
        firstCheckboxStack.spacing = 14
        firstCheckboxStack.alignment = .top
        
        secondCheckboxStack.axis = .horizontal
        secondCheckboxStack.spacing = 14
        secondCheckboxStack.alignment = .top
        
        let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .medium)

        backButton.setImage(
            UIImage(systemName: "chevron.left", withConfiguration: config),
            for: .normal
        )
        backButton.tintColor = .black
        backButton.contentHorizontalAlignment = .leading
        backButton.addTarget(self, action: #selector(backTapped), for: .touchDown)
        
        nikeLogo.image = UIImage(named: "logo-nike")
        nikeLogo.tintColor = .black
        nikeLogo.contentMode = .left
        
        let lgTitleDescriptor = UIFontDescriptor.preferredFontDescriptor(withTextStyle: .largeTitle)
        let lgTitleBoldDescriptor = lgTitleDescriptor.addingAttributes([
            .traits: [UIFontDescriptor.TraitKey.weight: UIFont.Weight.bold]
        ])
        
        titleLabel.text = "Now let’s make you a\nNike Member."
        titleLabel.font = UIFont(descriptor: lgTitleBoldDescriptor, size: 0)
        titleLabel.adjustsFontForContentSizeCategory = true
        titleLabel.numberOfLines = 0
        titleLabel.textColor = .black
        
        sendCodeLabel.text = "We’ve sent a code to"
        sendCodeLabel.font = UIFont.preferredFont(forTextStyle: .body)
        sendCodeLabel.adjustsFontForContentSizeCategory = true
        sendCodeLabel.numberOfLines = 0
        sendCodeLabel.textColor = .black
        
        emailLabel.text = "john@mail.com"
        emailLabel.font = UIFont.preferredFont(forTextStyle: .body)
        emailLabel.adjustsFontForContentSizeCategory = true
        emailLabel.maximumContentSizeCategory = .accessibilityLarge
        emailLabel.numberOfLines = 0
        emailLabel.textColor = .gray
        
        editButton.setTitle("Edit", for: .normal)
        editButton.setTitleColor(.black, for: .normal)
        editButton.titleLabel?.font = UIFont.preferredFont(forTextStyle: .headline)
        editButton.titleLabel?.adjustsFontForContentSizeCategory = true
        editButton.titleLabel?.maximumContentSizeCategory = .accessibilityLarge
        editButton.titleLabel?.setUnderline()
        
        resendLabel.text = "Resend in 28"
        resendLabel.font = UIFont.preferredFont(forTextStyle: .caption1)
        resendLabel.adjustsFontForContentSizeCategory = true
        resendLabel.maximumContentSizeCategory = .accessibilityExtraLarge
        resendLabel.textColor = .gray
        resendLabel.textAlignment = .left
        
        firstRequirementLabel.text = "✕ Minimum of 8 characters"
        secondRequirementLabel.text = "✕ Uppercase, lowercase letters and one number"
        [firstRequirementLabel, secondRequirementLabel].forEach {
            $0.font = UIFont.preferredFont(forTextStyle: .caption1)
            $0.adjustsFontForContentSizeCategory = true
            $0.maximumContentSizeCategory = .accessibilityLarge
            $0.numberOfLines = 0
            $0.textColor = .gray
        }
        
        rewardLabel.text = "Get a Nike Member Reward on your birthday."
        rewardLabel.font = UIFont.preferredFont(forTextStyle: .caption1)
        rewardLabel.adjustsFontForContentSizeCategory = true
        rewardLabel.maximumContentSizeCategory = .accessibilityLarge
        rewardLabel.numberOfLines = 0
        rewardLabel.textColor = .gray
        
        firstCheckLabel.text = "Sign up for emails to get updates from Nike on products, offers and your Member benifits."
        secondCheckLabel.text = "I agree to Nike’s Privacy Policy and Terms of Use."
        [firstCheckLabel, secondCheckLabel].forEach {
            $0.font = UIFont.preferredFont(forTextStyle: .callout)
            $0.adjustsFontForContentSizeCategory = true
            $0.maximumContentSizeCategory = .accessibilityLarge
            $0.numberOfLines = 0
            $0.textColor = .black
        }
        
        let symbolConfig = UIImage.SymbolConfiguration(textStyle: .body)
        
        [firstCheckboxButton, secondCheckboxButton].forEach {
            $0.setImage(UIImage(systemName: "square", withConfiguration: symbolConfig), for: .normal)
            $0.setImage(UIImage(systemName: "checkmark.square.fill", withConfiguration: symbolConfig), for: .selected)
            $0.tintColor = .black
            $0.adjustsImageSizeForAccessibilityContentSizeCategory = true
            $0.maximumContentSizeCategory = .accessibilityMedium
        }
        
        let textFields = [codeTextField, firstNameTextField, surnameTextField, passwordTextField, dateTextField]
        textFields.forEach {
            $0.layer.cornerRadius = 8
            $0.layer.borderWidth = 1
            $0.layer.borderColor = UIColor.systemGray4.cgColor
            $0.font = UIFont.systemFont(ofSize: 16)
            $0.textColor = .black
            $0.leftView = createPaddingView(width: 16)
            $0.leftViewMode = .always
        }
        
        codeTextField.placeholder = "Code"
        codeTextField.font = UIFont.preferredFont(forTextStyle: .body)
        codeTextField.adjustsFontForContentSizeCategory = true
        codeTextField.maximumContentSizeCategory = .accessibilityMedium

        codeTextField.rightView = createIconRightView(systemName: "arrow.triangle.2.circlepath")
        codeTextField.rightViewMode = .always

        firstNameTextField.placeholder = "First name"
        firstNameTextField.font = UIFont.preferredFont(forTextStyle: .body)
        firstNameTextField.adjustsFontForContentSizeCategory = true
        firstNameTextField.maximumContentSizeCategory = .accessibilityMedium

        surnameTextField.placeholder = "Surname"
        surnameTextField.font = UIFont.preferredFont(forTextStyle: .body)
        surnameTextField.adjustsFontForContentSizeCategory = true
        surnameTextField.maximumContentSizeCategory = .accessibilityMedium

        passwordTextField.placeholder = "Password"
        passwordTextField.isSecureTextEntry = true
        passwordTextField.font = UIFont.preferredFont(forTextStyle: .body)
        passwordTextField.adjustsFontForContentSizeCategory = true
        passwordTextField.maximumContentSizeCategory = .accessibilityMedium

        passwordTextField.rightView = createIconRightView(systemName: "eye")
        passwordTextField.rightViewMode = .always

        dateTextField.placeholder = "Date of Birth"
        dateTextField.font = UIFont.preferredFont(forTextStyle: .body)
        dateTextField.adjustsFontForContentSizeCategory = true
        dateTextField.maximumContentSizeCategory = .accessibilityMedium

        dateTextField.rightView = createIconRightView(systemName: "calendar")
        dateTextField.rightViewMode = .always

        signUpButton.setTitle("Create Account", for: .normal)
        signUpButton.setTitleColor(.white, for: .normal)
        signUpButton.backgroundColor = .black
        signUpButton.layer.cornerRadius = 24
        
        signUpButton.titleLabel?.font = UIFont.preferredFont(forTextStyle: .body)

        signUpButton.titleLabel?.adjustsFontForContentSizeCategory = true
        signUpButton.maximumContentSizeCategory = .accessibilityLarge
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            mainStackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            mainStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 36),
            mainStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -36),
            mainStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
            
            backButton.heightAnchor.constraint(equalToConstant: 32),
            nikeLogo.heightAnchor.constraint(equalToConstant: 32),
            
            codeTextField.heightAnchor.constraint(equalToConstant: 56),
            firstNameTextField.heightAnchor.constraint(equalToConstant: 56),
            surnameTextField.heightAnchor.constraint(equalToConstant: 56),
            passwordTextField.heightAnchor.constraint(equalToConstant: 56),
            dateTextField.heightAnchor.constraint(equalToConstant: 56),
            
            firstCheckboxButton.widthAnchor.constraint(equalToConstant: 24),
            firstCheckboxButton.heightAnchor.constraint(equalToConstant: 24),
            secondCheckboxButton.widthAnchor.constraint(equalToConstant: 24),
            secondCheckboxButton.heightAnchor.constraint(equalToConstant: 24),
            
            signUpButton.heightAnchor.constraint(equalToConstant: 48)
        ])
    }
    
    @objc private func backTapped() {
        onBackButtonTapped?()
    }
    
    private func createPaddingView(width: CGFloat) -> UIView {
        return UIView(frame: CGRect(x: 0, y: 0, width: width, height: 1))
    }
    
    private func createIconRightView(systemName: String) -> UIView {
        let container = UIView(frame: CGRect(x: 0, y: 0, width: 44, height: 56))
        let imageView = UIImageView(image: UIImage(systemName: systemName))
        imageView.tintColor = .black
        imageView.contentMode = .center
        imageView.frame = CGRect(x: 0, y: 0, width: 34, height: 56)
        container.addSubview(imageView)
        return container
    }
}

extension UILabel {
    func setUnderline() {
        guard let text = self.text else { return }
        let attributedString = NSMutableAttributedString(string: text)
        attributedString.addAttribute(NSAttributedString.Key.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: NSRange(location: 0, length: attributedString.length))
        self.attributedText = attributedString
    }
}

extension UIButton {
    func setUnderline() {
        guard let title = self.titleLabel?.text else { return }
        let attributedString = NSMutableAttributedString(string: title)
        attributedString.addAttribute(NSAttributedString.Key.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: NSRange(location: 0, length: attributedString.length))
        self.setAttributedTitle(attributedString, for: .normal)
    }
}


