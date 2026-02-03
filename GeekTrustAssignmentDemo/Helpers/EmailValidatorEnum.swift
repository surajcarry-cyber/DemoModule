//
//  EmailValidatorEnum.swift
//  GeekTrustAssignmentDemo
//
//  Created by Suraj Parshad on 03/02/26.
//

import Foundation
import UIKit

enum EmailValidationResult {
    case valid
    case empty
    case containsSpaces
    case missingAt
    case multipleAt
    case invalidDots
    case invalidCharacters
    case invalidFormat
}


//Func validateEmail

func validateEmail(_ email: String?) -> EmailValidationResult {
    guard let email = email, !email.isEmpty else {
        return .empty
    }
    if email.contains(" ") {
        return .containsSpaces
    }
    let atCount = email.filter { $0 == "@" }.count
    if atCount == 0 {
        return .missingAt
    }
    if atCount > 1 {
        return .multipleAt
    }
    if email.contains("..") ||
        email.hasPrefix(".") ||
        email.hasSuffix(".") {
        return .invalidDots
    }
    let invalidCharRegex = "[^A-Za-z0-9@._%+-]"
    if email.range(of: invalidCharRegex, options: .regularExpression) != nil {
        return .invalidCharacters
    }
    let finalRegex =
    "^[A-Za-z0-9]+([._%+-]?[A-Za-z0-9]+)*@[A-Za-z0-9]+(-?[A-Za-z0-9]+)*(\\.[A-Za-z]{2,})+$"
    
    let predicate = NSPredicate(format: "SELF MATCHES %@", finalRegex)
    if !predicate.evaluate(with: email) {
        return .invalidFormat
    }
    return .valid
}

enum ValidationMessages {
    
    static let error = "Error"
    static let invalidEmailtitle = "Invalid Email"
    static let emptyEmail = "Email cannot be empty"
    static let invalidEmail = "Please enter a valid email"
    static let spaceNotAllowed = "Email should not contain spaces"
    static let emptyContainSpecial = "Email cannot be empty"
    static let emailContainDot = "Please enter a valid email"
    static let emptyContainonlyOneSpecial = "Email should not contain spaces"
    static let invalidCharacters = "Please enter a valid email"
    static let validEmail = "Email is valid ✅"
}

func showAlert(title: String, message: String, vc: UIViewController) {
    let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
    alert.addAction(UIAlertAction(title: "OK", style: .default))
    vc.present(alert, animated: true)
    
}
