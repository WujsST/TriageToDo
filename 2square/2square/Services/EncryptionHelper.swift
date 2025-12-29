//
//  EncryptionHelper.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation
import CryptoKit

class EncryptionHelper {
    // MARK: - Constants

    private static let keyIdentifier = "audio_encryption_key"

    // MARK: - Public Methods

    static func encryptFile(at sourceURL: URL) throws -> URL {
        // Read file data
        let data = try Data(contentsOf: sourceURL)

        // Get or generate encryption key
        let key = try getOrCreateEncryptionKey()

        // Encrypt data
        let sealedBox = try AES.GCM.seal(data, using: key)
        let encryptedData = sealedBox.combined!

        // Create encrypted file URL
        let encryptedURL = sourceURL.deletingPathExtension().appendingPathExtension("m4a.enc")

        // Write encrypted data
        try encryptedData.write(to: encryptedURL)

        // Delete original file
        try FileManager.default.removeItem(at: sourceURL)

        return encryptedURL
    }

    static func decryptFile(at sourceURL: URL) throws -> Data {
        // Read encrypted data
        let encryptedData = try Data(contentsOf: sourceURL)

        // Get encryption key
        let key = try getOrCreateEncryptionKey()

        // Decrypt data
        let sealedBox = try AES.GCM.SealedBox(combined: encryptedData)
        let decryptedData = try AES.GCM.open(sealedBox, using: key)

        return decryptedData
    }

    // MARK: - Private Methods

    private static func getOrCreateEncryptionKey() throws -> SymmetricKey {
        // Try to load existing key from Keychain
        if let existingKey = try? loadKeyFromKeychain() {
            return existingKey
        }

        // Generate new key
        let newKey = SymmetricKey(size: .bits256)

        // Save to Keychain
        try saveKeyToKeychain(newKey)

        return newKey
    }

    private static func saveKeyToKeychain(_ key: SymmetricKey) throws {
        let keyData = key.withUnsafeBytes { Data($0) }

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: keyIdentifier,
            kSecValueData as String: keyData,
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlock
        ]

        // Delete any existing item
        SecItemDelete(query as CFDictionary)

        // Add new item
        let status = SecItemAdd(query as CFDictionary, nil)

        guard status == errSecSuccess else {
            throw EncryptionError.keychainError
        }
    }

    private static func loadKeyFromKeychain() throws -> SymmetricKey {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: keyIdentifier,
            kSecReturnData as String: true
        ]

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard status == errSecSuccess,
              let keyData = result as? Data else {
            throw EncryptionError.keyNotFound
        }

        return SymmetricKey(data: keyData)
    }
}

// MARK: - Errors

enum EncryptionError: LocalizedError {
    case keychainError
    case keyNotFound
    case encryptionFailed
    case decryptionFailed

    var errorDescription: String? {
        switch self {
        case .keychainError:
            return "Failed to save encryption key to Keychain"
        case .keyNotFound:
            return "Encryption key not found"
        case .encryptionFailed:
            return "Failed to encrypt file"
        case .decryptionFailed:
            return "Failed to decrypt file"
        }
    }
}
