# Install Sidekick

Sidekick requires macOS 14 or later. The universal app supports Apple silicon and Intel Macs. Testing has been on Apple silicon only.

## Download

1. Open the [latest GitHub release](https://github.com/verluna-ai/Sidekick/releases/latest).
2. Under **Assets**, download the app archive, currently `Sidekick-1.6.0.zip`. The **Source code** archives are for developers.
3. Unzip the download and drag **Sidekick.app** into **Applications**.

The redesigned panel in the [README](../README.md) is in **1.7.0-rc.1**. To try it before release, [build from source](../README.md#build-from-source).

## First launch

Apple hasn’t notarized Sidekick. If macOS says it can’t verify the app, proceed only if you trust the download and obtained it from this repository.

1. Open **Sidekick** from Applications. If the verification alert appears, click **Done**.
2. Open **System Settings → Privacy & Security**. Scroll to **Security**, find the message about Sidekick, and click **Open Anyway**.
3. Confirm **Open** and authenticate if asked. macOS remembers this choice for the app.

If the button is missing, try opening Sidekick again and return to **Privacy & Security**. If the warning says the app is damaged or will harm your Mac, stop and check [Apple’s guidance on opening downloaded apps](https://support.apple.com/en-us/102445).

The welcome window in 1.6.0 shows your notes folder and shortcut. Press **⌃⌥⌘N** (Control–Option–Command–N) or click the menu bar icon to show the panel. Press **⌘T** to create a note. Sidekick saves it automatically.

## Updating

Quit Sidekick, download the new app from [Releases](https://github.com/verluna-ai/Sidekick/releases), and replace the copy in Applications. Your notes live outside the app. Updating to 1.7 keeps your existing library in place.

Sidekick doesn’t update itself. To get release notifications, choose **Watch → Custom → Releases** on [GitHub](https://github.com/verluna-ai/Sidekick).

## Building locally

Follow the [build instructions](../README.md#build-from-source) to make an app in the checkout. The local release build uses the same notes folder as the installed app. On a fresh install from `main`, click **Record Shortcut** in the welcome card or window to choose your global shortcut. You can leave it blank and use the menu bar icon. Upgrades keep your saved shortcut.

- `./build-and-run.sh` replaces `/Applications/Sidekick.app`, stops any running copy, and launches the new build.
- `Scripts/package.sh <version>` creates the universal archive at `dist/Sidekick-<version>.zip`.

[Using Sidekick](GUIDE.md) · [Changelog](../CHANGELOG.md) · [Back to Sidekick](../README.md)
