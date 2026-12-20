import KeyboardShortcuts

extension KeyboardShortcuts.Name {
    // Keep the existing key so upgrades retain the user's shortcut. A fresh install claims no keys.
    static let togglePanel = Self("togglePanel")
}

final class HotkeyManager {
    var onPress: (() -> Void)?

    /// Listen even when unassigned. The recorder registers the chosen keys without a relaunch.
    func register() {
        KeyboardShortcuts.onKeyUp(for: .togglePanel) { [weak self] in
            self?.onPress?()
        }
    }

    func unregister() {
        KeyboardShortcuts.removeAllHandlers()
    }
}
