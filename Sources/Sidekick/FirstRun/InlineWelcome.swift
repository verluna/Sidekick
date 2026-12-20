import SwiftUI

/// A sibling of the editor. No welcome text, attachments or example files ever enter the draft.
struct InlineWelcome: View {
    @ObservedObject var store: NoteStore
    let dismiss: () -> Void
    let focusEditor: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 6) {
                Image(nsImage: NSApp.applicationIconImage)
                    .resizable().frame(width: 32, height: 32).accessibilityHidden(true)
                Text("Welcome to Sidekick")
                    .font(.system(size: 15, weight: .semibold)).accessibilityAddTraits(.isHeader)
                Spacer(minLength: 0)
                Button(action: dismiss) {
                    Image(systemName: "xmark").font(.system(size: 10, weight: .medium))
                        .frame(width: 24, height: 24).contentShape(Rectangle())
                }
                .foregroundStyle(.secondary).accessibilityLabel("Dismiss welcome")
            }
            WelcomeShortcut(onRecord: focusEditor)
            HStack {
                Text("New note")
                Spacer()
                ShortcutLabel(keys: "⌘T")
            }
            HStack {
                Text("Save notes in")
                Spacer(minLength: 4)
                Menu {
                    Label("On My Mac", systemImage: "checkmark")
                    Button("iCloud Drive…") { NotesFolderPicker.choose(.cloud, store: store) }
                    Button("Choose Folder…") { NotesFolderPicker.choose(.open, store: store) }
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "folder")
                        Text("On My Mac")
                    }
                }
                .menuStyle(.borderlessButton).menuIndicator(.visible).tint(.accentColor).fixedSize()
                .accessibilityLabel("Notes folder, On My Mac")
                .help((store.notesFolderURL.path as NSString).abbreviatingWithTildeInPath)
            }
            Divider()
            Button {
                (NSApp.delegate as? AppDelegate)?.openGuide()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "book")
                    Text("Discover Sidekick")
                    Spacer()
                    Image(systemName: "chevron.right").font(.system(size: 10, weight: .semibold))
                }.contentShape(Rectangle())
            }
            .foregroundStyle(Color.accentColor)
            .font(.system(size: 12, weight: .medium))
        }
        .buttonStyle(.plain)
        .font(.system(size: 12))
        .padding(14)
        .background(Color.primary.opacity(0.045), in: RoundedRectangle(cornerRadius: 14))
        .frame(maxWidth: 350)
    }
}

/// Both first-launch paths offer the same blank recorder, even when the library already has notes.
struct WelcomeShortcut: View {
    var onRecord: (() -> Void)? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack {
                Text("Global shortcut").fontWeight(.medium)
                Spacer(minLength: 4)
                GlobalShortcutRecorder { shortcut in
                    // Let the recorder resign its field editor before returning to the draft.
                    if shortcut != nil, let onRecord { DispatchQueue.main.async { onRecord() } }
                }
            }
            Text("Choose a shortcut to show or hide Sidekick from any app.")
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

struct ShortcutLabel: View {
    let keys: String
    var body: some View {
        Text(keys).font(.system(size: 12, weight: .medium))
            .padding(.horizontal, 7).frame(height: 21)
            .background(Color.primary.opacity(0.065), in: RoundedRectangle(cornerRadius: 5))
            .fixedSize()
    }
}
