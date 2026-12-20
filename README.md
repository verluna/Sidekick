<p>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/media/sidekick-dark.png">
    <img src="docs/media/sidekick-light.png" height="56" alt="Sidekick">
  </picture>
</p>

**Capture a thought without losing your place.**
Sidekick is an ADHD-friendly Markdown notepad for Mac, built to cut down on context switching. Open it from the menu bar or with your own shortcut, jot down what’s on your mind, and press <kbd>Esc</kbd>. Your work stays in view.

**Works with AI tools.** Sidekick saves each note as a plain `.md` file. With your permission, AI assistants that support local files can read and edit those notes directly. No exports or plugins needed.

**[Download 1.6.0](https://github.com/verluna-ai/Sidekick/releases/tag/v1.6.0)** · [Install guide](docs/INSTALL.md) · [Shortcuts](docs/GUIDE.md) · [Changelog](CHANGELOG.md) · [MIT](LICENSE)

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/media/panel-dark.png">
    <img src="docs/media/panel-light.png" width="760" alt="Sidekick on the right edge of the desktop, with the Studio folder open and one of three tasks complete in Launch checklist">
  </picture>
  <br>
  <sub>Screenshots show <strong>1.7.0-rc.1</strong> with sample notes. The latest published version is <strong>1.6.0</strong>.</sub>
</p>

## What it does

| Task | Sidekick |
| --- | --- |
| **Capture** | Press <kbd>⌘T</kbd> for a new note. Sidekick saves as you type and uses the title as the filename. |
| **Focus** | Pin a note called *Later*. When you remember something mid-task, add a line and keep going. |
| **Write** | Type Markdown or format text directly. Paste a URL over selected text to make a link. |
| **Organize** | Pin notes or drag them into order. In 1.7, each sidebar folder is a real folder in Finder. |
| **Tasks** | Make a checklist with <kbd>⇧⌘L</kbd>. In 1.7, a ring beside each heading shows your progress. |
| **Find** | Search by title, text, or link address. In 1.7, preview results with <kbd>↑</kbd> and <kbd>↓</kbd> without leaving your draft. |
| **Use AI** | Ask your assistant to turn the action items in `Meeting.md` into a checklist. When it saves the file, the checklist appears in Sidekick. |

| Browse | Write | Search |
| --- | --- | --- |
| ![Studio and Unsorted in the compact sidebar](docs/media/browse.png) | ![Launch checklist with a progress ring beside Before Thursday](docs/media/editor.png) | ![All notes search for Nina with a preview of Design review](docs/media/search.png) |

## Principles

- **Your files stay yours.** Edit a note in another app and Sidekick picks up the change.
- **Keep the original Markdown.** Untouched blocks retain every byte, including line endings.
- **Private by default.** No account or telemetry. [Site icons](docs/GUIDE.md#privacy) are optional and off by default.
- **Native to macOS.** Built with SwiftUI and AppKit, always available from the menu bar.

## Quick start

Requires macOS 14 or later. Universal download for Apple silicon and Intel, tested on Apple silicon only.

1. Download `Sidekick-1.6.0.zip` from [Releases](https://github.com/verluna-ai/Sidekick/releases/tag/v1.6.0), unzip it, and move **Sidekick.app** to Applications.
2. Open Sidekick. The download isn’t notarized by Apple. If macOS blocks it, follow the [first launch instructions](docs/INSTALL.md#first-launch).
3. Click the menu bar icon, then press <kbd>⌘T</kbd> to start a note. Change the shortcut or notes folder in **Settings** (<kbd>⌘,</kbd>).

**On [main](#build-from-source)**, click **Record Shortcut** on first launch and press the keys you want to use from any app. New installs start with no global shortcut. Updates keep your saved shortcut.

[Updating](docs/INSTALL.md#updating) · [1.6 shortcuts](https://github.com/verluna-ai/Sidekick/blob/v1.6.0/README.md#keyboard-shortcuts) · [1.7 shortcuts](docs/GUIDE.md#keyboard-shortcuts)

## How it works

```text
Markdown files  ↔  NoteStore  ↔  OpenNote  ↔  NoteTextView  ↔  NoteDocument
```

[NoteStore](Sources/Sidekick/Store) watches your folder. [OpenNote](Sources/Sidekick/NewEditor/OpenNote.swift) checks for changes on disk before saving. The [editor](Sources/Sidekick/NewEditor) displays formatted text, and [NoteDocument](Sources/NoteDocument) reads and writes Markdown.

## Build from source

To try the latest changes on `main`, use full Xcode 15 or later with Swift 5.9 or later.

```bash
git clone https://github.com/verluna-ai/Sidekick.git
cd sidekick
Scripts/make-app.sh .build/Sidekick.app
```

The build goes to `.build/Sidekick.app` and leaves your installed app in place. Quit any running copy before opening it. Run the test suite with `swift test`.

[Architecture](docs/ARCHITECTURE.md) · [Debug harness](docs/DEBUG-HARNESS.md) · [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md)

## Status

**1.6.0** is the [latest published release](https://github.com/verluna-ai/Sidekick/releases/latest). **1.7.0-rc.1** introduced folders, checklist progress, search previews, and a chance to review unsaved edits before quitting. The latest source also lets you choose your first global shortcut during setup.

See the [changelog](CHANGELOG.md) for the full release notes and the [roadmap](docs/ROADMAP.md) for what’s next.

## License

[MIT](LICENSE) © Oğuz Oral. Built with help from [Claude Code](https://claude.ai/code).
