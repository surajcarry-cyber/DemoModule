//
//  LoginViewController.swift
//  GeekTrustAssignmentDemo
//
//  Created by Suraj Parshad on 03/02/26.
//

import UIKit
import Foundation

class LoginViewController: UIViewController {
    
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var btnSignUp: UIButton!
    @IBOutlet weak var btnLogin: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        btnLogin.layer.cornerRadius = 10
        
        // read the keychain value here
        if getEmail() != nil && getPassword() != nil {
               navigateToHomeScreen()
           }
        
        
    }
    
    @IBAction func btnSignUpAction(_ sender: Any) {
        print("Hello Kitty")
    }
    
    @IBAction func btnLoginAction(_ sender: Any) {
        let result = validateEmail(txtEmail.text)
        switch result {
        case .valid:
            passwordRegex()
            
        case .empty:
            showAlert(title:ValidationMessages.error, message: ValidationMessages.emptyEmail, vc: self)
        case .containsSpaces:
            showAlert(title:ValidationMessages.invalidEmailtitle, message: ValidationMessages.spaceNotAllowed, vc: self)
        case .missingAt:
            showAlert(title:ValidationMessages.invalidEmailtitle, message: ValidationMessages.emptyContainSpecial, vc: self)
        case .multipleAt:
            showAlert(title:ValidationMessages.invalidEmailtitle, message: ValidationMessages.emptyContainonlyOneSpecial, vc: self)
        case .invalidDots:
            showAlert(title:ValidationMessages.invalidEmailtitle, message: ValidationMessages.emailContainDot, vc: self)
        case .invalidCharacters:
            showAlert(title:ValidationMessages.invalidEmailtitle, message: ValidationMessages.invalidCharacters, vc: self)
        case .invalidFormat:
            showAlert(title:ValidationMessages.invalidEmailtitle, message: ValidationMessages.invalidEmail, vc: self)
        }
    }
}
extension LoginViewController{
    
    func passwordRegex(){
        let result = validatePassword(txtPassword.text)
        switch result {
        case .valid:
            print("✅ Password is valid")
            login()
            
        case .empty:
            showAlert(title:ValidationMessages.error, message: PasswordMessages.empty, vc: self)
            
        case .tooShort:
            showAlert(title:PasswordMessages.invalidPassword, message: PasswordMessages.tooShort, vc: self)
            
        case .missingUppercase:
            showAlert(title:PasswordMessages.invalidPassword, message: PasswordMessages.uppercase, vc: self)
            
        case .missingLowercase:
            showAlert(title:PasswordMessages.invalidPassword, message: PasswordMessages.lowercase, vc: self)
            
        case .missingNumber:
            showAlert(title:PasswordMessages.invalidPassword, message: PasswordMessages.number, vc: self)
            
        case .missingSpecialChar:
            showAlert(title:PasswordMessages.invalidPassword, message: PasswordMessages.special, vc: self)
            
        case .containsSpaces:
            showAlert(title:PasswordMessages.invalidPassword, message: PasswordMessages.spaces, vc: self)
        }
    }
    
    // Login and Navigate to home screen
    func login(){
        let email = txtEmail.text ?? ""
        let password = txtPassword.text ?? ""
        
        // After successful API login If? then save the token password ,email in keychain
        saveCredentials(email: email, password: password)
        navigateToHomeScreen()
        
        
        
    }
    // Get the Email from keyChain
    func getEmail() -> String? {
        guard let data = KeychainHelper.shared.read(
            service: KeychainKeys.service,
            account: KeychainKeys.email
        ) else { return nil }
        return String(decoding: data, as: UTF8.self)
    }
    
    // Get the Password from keyChain
    func getPassword() -> String? {
        guard let data = KeychainHelper.shared.read(
            service: KeychainKeys.service,
            account: KeychainKeys.password
        ) else {return nil }
        return String(decoding: data, as: UTF8.self)
        
    }
    
    
    // Navigate to ProductListViewController after saving the data into keychain
    func navigateToHomeScreen() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let homeVC = storyboard.instantiateViewController(
            withIdentifier: "ProductListViewController"
        )
        navigationController?.pushViewController(homeVC, animated: true)
    }
}
