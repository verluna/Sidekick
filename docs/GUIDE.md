# Using Sidekick

On first launch with the latest source, click **Record Shortcut** next to **Global shortcut**, then press the key combination you want to use to show or hide Sidekick from any app. The field starts empty. If you skip it, click the menu bar icon to show or hide the panel.

Open **Settings** with **⌘,** to set, change, or clear the shortcut. You can also right-click the menu bar icon for Settings. Updating keeps your saved shortcut, including one assigned by a previous version.

## Which version are you using?

| Action | [1.6.0](https://github.com/verluna-ai/Sidekick/releases/tag/v1.6.0) | [Latest source](../README.md#build-from-source) |
| --- | --- | --- |
| Global shortcut | ⌃⌥⌘N by default | Choose on first launch |
| New note | ⌘T or ⌘N | ⌘T |
| Search all notes | ⇧⌘F | ⌘F → **All notes** |
| Open **Aa** | — | ⇧⌘F |
| Choose a library in Settings | **Notes Folder → Browse** | **Notes folder → Open another folder** |

[All 1.6.0 shortcuts](https://github.com/verluna-ai/Sidekick/blob/v1.6.0/README.md#keyboard-shortcuts) · [All shortcuts on main](#keyboard-shortcuts)

The published version, **1.6.0**, saves new libraries in `~/Library/Application Support/Sidekick`. The rest of this guide covers `main`.

## Write a note

Start typing in the blank note on first launch or press **⌘T** to create a note. Press **⇧Tab** at the start of the note to rename it, then **Return** to resume writing. For an in-app tour, choose **Help → Discover Sidekick** or right-click the menu bar icon.

Select text to show the floating toolbar. Click **…** for more styles. **Escape** hides the toolbar and keeps the selection. You can also type Markdown directly. At the start of a line, type `#`, `-`, or `>` followed by a space for a heading, bullet, or quote.

- **Tasks.** Click the circle or press **⌘Return** to toggle a task. Each heading tracks the tasks below it. Tasks above the first heading count toward the badge beside the note details. Empty tasks don’t count.
- **Links.** Paste an address over selected text to link it, or drag in a browser tab to use the page title. Click a link to edit it or **⌘-click** to open it in your browser.
- **Code and tables.** Type three backticks on a blank line to start a code block. Its copy button preserves indentation and line breaks. Sidekick also displays Markdown tables.

## Browse and search

Press **⌥⌘S** to browse the sidebar. The blue outline follows the arrow keys while the color stripe stays on the open note. **Return** opens the highlighted note. **Escape** goes back to your draft.

Press **⌘F** or click **Find**. Expand **Replace** to change one match or all matches in the open note. Choose **All notes** to search the library. Hover over a result or use **↑** and **↓** to preview it. Click or press **Return** to open the note at the first match. In a narrow panel, **Show all results** reveals the list. If nothing matches, you can create a note in Unsorted with the search text as its title.

## Manage files

Each note’s title is its filename without the `.md` extension. Sidebar folders correspond to one level of subfolders on disk. **Unsorted** shows notes stored directly in the library. Drag notes to move or reorder them. Right-click a note to pin it. Sidekick stores pins and ordering in `.sidekick-order.json`.

Middle-click a note or choose **Delete** from its context menu or the Note menu. Confirm **Move to Trash** or press **Escape** to cancel. To restore the note, click **Undo** or press **⌘Z** before your next edit.

New installations use `~/Sidekick` or a free name such as `~/Sidekick 2` if that path is taken. Updating keeps your previous library. You can choose a local folder or one in iCloud Drive. Open **Settings → Notes folder** to reveal the folder in Finder or change libraries.

- **Move my notes** transfers notes, folders, pins, and order to an empty folder. Sidekick verifies the copies before moving the original notes to the Trash. Other files stay in place.
- **Open another folder** switches libraries and leaves your current files in place.

Edits from other apps appear automatically. If you also have unsaved edits, choose **Keep My Edits** or **Reload from Disk**. When you quit with unsaved changes, Sidekick offers to review them. If the original file has moved or disappeared, you can save a copy in Unsorted.

## Keyboard shortcuts

| Action | Keys |
| --- | --- |
| Show or hide the panel (anywhere) | Your global shortcut, unassigned until you set it |
| Hide the panel (first closes the find bar or clears a search) | Escape |
| New note, ready to type in the body | ⌘T |
| Browse notes | ⌥⌘S |
| Move through the list, collapse or expand a folder | ↑ ↓, ← → |
| Open the highlighted note, or return to the original note | Return, Escape |
| New folder | ⇧⌘N |
| Reload notes from the folder | ⌘R |
| Find in note, next, previous | ⌘F, ⌘G, ⇧⌘G |
| Use selection for Find | ⌘E |
| Undo, redo | ⌘Z, ⇧⌘Z |
| Restore the last deleted note before editing text | ⌘Z |
| Focus the editor toolbar | ⌥⌘T |
| Move between tools, activate a tool, return to writing | ← → or Tab, Return or Space, Escape |
| Open or close Aa in the editor | ⇧⌘F |
| Bold, italic, underline | ⌘B, ⌘I, ⌘U |
| Strikethrough | ⇧⌘X |
| Inline code | ⌥⌘C |
| Link (add or edit) | ⌘K |
| Bulleted list, numbered list, quote | ⇧⌘8, ⇧⌘7, ⇧⌘9 |
| Checklist | ⇧⌘L |
| Toggle the current task | ⌘Return |
| Heading 1, 2, 3, body text | ⌥⌘1, ⌥⌘2, ⌥⌘3, ⌥⌘0 |
| Open a link | ⌘-click |
| Rename from the start of the note | ⇧Tab |
| Move from the title to the note | Return or Tab |
| Insert a divider | type `/hr` or `/divider` on an empty line |
| Settings | ⌘, |

Cut, copy, paste, and select all use **⌘X**, **⌘C**, **⌘V**, and **⌘A**.

Press **⌥⌘T** to focus the toolbar. Use **←** and **→** to see a tool’s name and shortcut. In Settings and **Aa**, move with **Tab**, **⇧Tab**, **↑**, or **↓**. Press **Space** or **Return** to use the highlighted control. In Settings, **←** and **→** adjust panel width or collapse and expand the notes folder. **Escape** returns to the editor.

## Privacy

Sidekick has no accounts, analytics, telemetry, or crash reporting. It makes no network requests by default. Your notes stay in the folder you choose. If you choose a folder managed by a cloud service, that service handles syncing.

**Show site icons** is off by default. When enabled, Sidekick requests `https://<site>/favicon.ico` from linked sites without cookies and caches the icons under `~/Library/Caches`. It skips local network addresses. Opening a link with **⌘-click** sends it to your default browser.

[Install and update](INSTALL.md) · [Back to Sidekick](../README.md)
