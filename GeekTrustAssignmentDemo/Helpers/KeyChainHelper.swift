//
//  KeyChainHelper.swift
//  GeekTrustAssignmentDemo
//
//  Created by Suraj Parshad on 03/02/26.
//

import Foundation
import Security


enum KeychainKeys {
    static let service = "com.myapp.credentials"
    static let email = "userEmail"
    static let password = "userPassword"
}


final class KeychainHelper {
    static let shared = KeychainHelper()
    private init() {}

    func save(_ data: Data, service: String, account: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: data
        ]

        // Remove existing item
        SecItemDelete(query as CFDictionary)

        // Add new item
        SecItemAdd(query as CFDictionary, nil)
    }

    func read(service: String, account: String) -> Data? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var dataTypeRef: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &dataTypeRef)

        if status == errSecSuccess {
            return dataTypeRef as? Data
        }
        return nil
    }

    func delete(service: String, account: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]

        SecItemDelete(query as CFDictionary)
    }
}


func saveCredentials(email: String, password: String) {

    KeychainHelper.shared.save(
        Data(email.utf8),
        service: KeychainKeys.service,
        account: KeychainKeys.email
    )

    KeychainHelper.shared.save(
        Data(password.utf8),
        service: KeychainKeys.service,
        account: KeychainKeys.password
    )
}
