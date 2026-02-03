//
//  PaswordValidator.swift
//  GeekTrustAssignmentDemo
//
//  Created by Suraj Parshad on 03/02/26.
//

import Foundation

enum PasswordValidationResult {
    case valid
    case empty
    case tooShort
    case missingUppercase
    case missingLowercase
    case missingNumber
    case missingSpecialChar
    case containsSpaces
}

enum PasswordMessages {
    static let empty = "Password cannot be empty."
    static let tooShort = "Password must be at least 8 characters."
    static let uppercase = "Password must contain at least one uppercase letter."
    static let lowercase = "Password must contain at least one lowercase letter."
    static let number = "Password must contain at least one number."
    static let special = "Password must contain at least one special character."
    static let spaces = "Password should not contain spaces."
    static let invalidPassword = "Invalid Password."
}

func validatePassword(_ password: String?) -> PasswordValidationResult {
    guard let password = password, !password.isEmpty else {
        return .empty
    }
    if password.contains(" ") {
        return .containsSpaces
    }
    if password.count < 8 {
        return .tooShort
    }
    if password.range(of: "[A-Z]", options: .regularExpression) == nil {
        return .missingUppercase
    }
    if password.range(of: "[a-z]", options: .regularExpression) == nil {
        return .missingLowercase
    }
    if password.range(of: "[0-9]", options: .regularExpression) == nil {
        return .missingNumber
    }
    if password.range(of: "[@$!%*?&]", options: .regularExpression) == nil {
        return .missingSpecialChar
    }
    return .valid
}


