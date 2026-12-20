import SwiftUI

struct FirstRunView: View {
    let sampleLibrary: Bool
    let onOpenSettings: () -> Void
    let onStart: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Image(nsImage: NSApp.applicationIconImage)
                .resizable()
                .frame(width: 72, height: 72)
                .accessibilityHidden(true)

            Text(Defaults.isPreview ? "Sidekick Preview" : "Welcome to Sidekick")
                .font(.system(size: 22, weight: .semibold))
                .accessibilityAddTraits(.isHeader)
                .padding(.top, 8)
            Text(sampleLibrary ? "Explore sample notes in a separate library."
                               : "Your notes are saved as Markdown files on this Mac.")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.top, 6)

            WelcomeShortcut()
                .font(.callout)
                .padding(.top, 22)

            Button("Discover Sidekick") { (NSApp.delegate as? AppDelegate)?.openGuide() }
                .buttonStyle(.link)
                .padding(.vertical, 16)

            Button(action: onStart) {
                Text("Start writing").fontWeight(.medium).frame(width: 236)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .keyboardShortcut(.defaultAction)
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 28)
        .padding(.top, 38)
        .frame(width: 362)
        .fixedSize(horizontal: false, vertical: true)
        .overlay(alignment: .topTrailing) {
            Button(action: onOpenSettings) {
                Image(systemName: "gearshape").frame(width: 28, height: 28).contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .foregroundStyle(.secondary)
            .help("Settings and notes folder")
            .accessibilityLabel("Open Settings")
            .padding(.trailing, 12)
            .padding(.top, 2)
        }
    }
}
