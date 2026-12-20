import KeyboardShortcuts
import SwiftUI

/// Keep the menu bar hint in sync whether the shortcut changes in onboarding, the guide or Settings.
struct GlobalShortcutRecorder: View {
    var onChange: ((KeyboardShortcuts.Shortcut?) -> Void)? = nil

    var body: some View {
        KeyboardShortcuts.Recorder(for: .togglePanel) { shortcut in
            onChange?(shortcut)
            (NSApp.delegate as? AppDelegate)?.updateStatusItemToolTip()
        }
        .fixedSize()
        .accessibilityLabel("Global shortcut")
        .help("Record a shortcut to show or hide Sidekick from any app")
    }
}
