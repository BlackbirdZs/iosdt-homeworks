//
//  EncryptionKeyManager.swift
//  JokesApp
//
//  Created by Anton Kruglov on 18.12.2026.
//

import Foundation
import KeychainSwift
import RealmSwift
import Security

final class EncryptionKeyManager {
    static let shared = EncryptionKeyManager()

    private init() {}
    private let keychain = KeychainSwift()
    private let keyName = "encryptionKey"

    func getAndCreateKey() -> Data {
        if let savedKey = keychain.getData(keyName) {
            return savedKey
        }
        let newKey = generateKey()
        keychain.set(newKey, forKey: keyName)
        return newKey
    }

    private func generateKey() -> Data {
        var key = Data(count: 64)
        _ = key.withUnsafeMutableBytes { (pointer: UnsafeMutableRawBufferPointer) in
            SecRandomCopyBytes(kSecRandomDefault, 64, pointer.baseAddress!)
        }
        return key
    }
}
