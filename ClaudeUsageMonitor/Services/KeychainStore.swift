import Foundation
import Security

// ─────────────────────────────────────────────────────────────────────────────
// KeychainStore — minimal wrapper over the macOS Keychain (Security.framework)
// for storing the Claude session token at rest, encrypted and gated by the
// login keychain. Replaces plaintext UserDefaults storage of the sessionKey.
//
// Accessibility: kSecAttrAccessibleAfterFirstUnlock so the menu-bar app can
// still refresh usage in the background once the user has unlocked the Mac at
// least once after boot (a WhenUnlocked item would fail behind a locked screen).
// ─────────────────────────────────────────────────────────────────────────────

enum KeychainStore {

    /// Service namespace for every item this app stores.
    private static let service = "com.claudeusagemonitor.credentials"

    // MARK: - Public API

    /// Stores `value` under `account`, or removes the item when `value` is nil.
    static func set(_ value: String?, for account: String) {
        guard let value, !value.isEmpty else {
            remove(account)
            return
        }
        let data = Data(value.utf8)

        // Try update first (preserves the existing item's ACL), then add.
        let query = baseQuery(account)
        let attributes: [String: Any] = [
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlock,
        ]

        let status = SecItemUpdate(query as CFDictionary, attributes as CFDictionary)
        if status == errSecItemNotFound {
            var insert = query
            insert[kSecValueData as String] = data
            insert[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlock
            SecItemAdd(insert as CFDictionary, nil)
        }
    }

    /// Reads the string stored under `account`, or nil if absent.
    static func get(_ account: String) -> String? {
        var query = baseQuery(account)
        query[kSecReturnData as String] = true
        query[kSecMatchLimit as String] = kSecMatchLimitOne

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        guard status == errSecSuccess,
              let data = result as? Data,
              let string = String(data: data, encoding: .utf8)
        else { return nil }
        return string
    }

    /// Deletes the item stored under `account` (no-op if absent).
    static func remove(_ account: String) {
        SecItemDelete(baseQuery(account) as CFDictionary)
    }

    // MARK: - Helpers

    private static func baseQuery(_ account: String) -> [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
        ]
    }
}
