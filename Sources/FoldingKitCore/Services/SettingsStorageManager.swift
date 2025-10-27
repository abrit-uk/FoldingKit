import Foundation

public class SettingsStorageManager {
    public nonisolated(unsafe) static let shared = SettingsStorageManager()

    private let iCloudStore = NSUbiquitousKeyValueStore.default
    private let localStore = UserDefaults.standard
    private var isUsingICloud: Bool

    private init() {
        isUsingICloud = iCloudStore.synchronize()

        if isUsingICloud {
            print("⚙️ Using iCloud Key-Value Store")
            migrateLocalToICloud()

            NotificationCenter.default.addObserver(
                self,
                selector: #selector(handleICloudStoreChange),
                name: NSUbiquitousKeyValueStore.didChangeExternallyNotification,
                object: iCloudStore
            )
        } else {
            print("⚙️ iCloud unavailable")
        }
    }

    public func setString(_ value: String?, forKey key: String) {
        if isUsingICloud {
            if let value {
                iCloudStore.set(value, forKey: key)
            } else {
                iCloudStore.removeObject(forKey: key)
            }
            iCloudStore.synchronize()
        }

        if let value {
            localStore.set(value, forKey: key)
        } else {
            localStore.removeObject(forKey: key)
        }
    }

    public func getString(forKey key: String) -> String? {
        if isUsingICloud, let value = iCloudStore.string(forKey: key) {
            return value
        }
        return localStore.string(forKey: key)
    }

    public func setData(_ value: Data?, forKey key: String) {
        if isUsingICloud {
            if let value {
                iCloudStore.set(value, forKey: key)
            } else {
                iCloudStore.removeObject(forKey: key)
            }
            iCloudStore.synchronize()
        }

        if let value {
            localStore.set(value, forKey: key)
        } else {
            localStore.removeObject(forKey: key)
        }
    }

    public func getData(forKey key: String) -> Data? {
        if isUsingICloud, let value = iCloudStore.data(forKey: key) {
            return value
        }
        return localStore.data(forKey: key)
    }

    public func setBool(_ value: Bool, forKey key: String) {
        if isUsingICloud {
            iCloudStore.set(value, forKey: key)
            iCloudStore.synchronize()
        }
        localStore.set(value, forKey: key)
    }

    public func getBool(forKey key: String, defaultValue: Bool = false) -> Bool {
        if isUsingICloud, iCloudStore.object(forKey: key) != nil {
            return iCloudStore.bool(forKey: key)
        }
        if localStore.object(forKey: key) != nil {
            return localStore.bool(forKey: key)
        }
        return defaultValue
    }

    public func removeObject(forKey key: String) {
        if isUsingICloud {
            iCloudStore.removeObject(forKey: key)
            iCloudStore.synchronize()
        }
        localStore.removeObject(forKey: key)
    }

    private func migrateLocalToICloud() {
        let keysToMigrate = ["sample_feature_enabled"]

        for key in keysToMigrate {
            let hasICloudValue = iCloudStore.object(forKey: key) != nil
            let hasLocalValue = localStore.object(forKey: key) != nil

            if hasLocalValue, !hasICloudValue {
                if let stringValue = localStore.string(forKey: key) {
                    iCloudStore.set(stringValue, forKey: key)
                } else if let dataValue = localStore.data(forKey: key) {
                    iCloudStore.set(dataValue, forKey: key)
                } else if let boolValue = localStore.object(forKey: key) as? Bool {
                    iCloudStore.set(boolValue, forKey: key)
                }
            }
        }

        iCloudStore.synchronize()
    }

    @objc private func handleICloudStoreChange(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let reason = userInfo[NSUbiquitousKeyValueStoreChangeReasonKey] as? Int else {
            return
        }

        if reason == NSUbiquitousKeyValueStoreServerChange ||
            reason == NSUbiquitousKeyValueStoreInitialSyncChange {
            Task { @MainActor in
                SettingsManager.shared.loadFromStorage()
            }

            NotificationCenter.default.post(name: .settingsDidChangeExternally, object: nil)
        }
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}

public extension Notification.Name {
    static let settingsDidChangeExternally = Notification.Name("SettingsDidChangeExternally")
}
