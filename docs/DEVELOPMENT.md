# Building ClipoMac

You need macOS 13 Ventura or later and Apple's command line tools:

```bash
xcode-select --install        # once
cd ClipoMac
./make-dmg.sh                 # → build/ClipoMac.dmg
```

## Signing and password prompts

`build.sh` creates a local signing certificate called "ClipoMac Local Signing" the first time you build (macOS may ask for your login password once to trust it). Every build after that is signed with the same certificate, so when macOS asks to let ClipoMac use the Keychain and you click **Always Allow**, it stays allowed across logins and updates. The same goes for Accessibility. To use the old throwaway signature instead, run `ADHOC=1 ./build.sh`.

## Releases

Raise `CFBundleVersion` in `Resources/Info.plist` by one, even if the version stays the same: installed copies compare that number with the "Build" line in the release. Write what is new in `RELEASE.md`, build the disk image on App4Arc's own Mac with `UNIVERSAL=1 ./make-dmg.sh`, push it as `files/ClipoMac.dmg` to the branch `release-files`, and run the **Publish** workflow on main.

## Where things are kept

- The vault folder is `~/Library/Application Support/ClipoMac/` (permissions `700`, files `600`). `history.vault` holds the encrypted index and text clips, and each image is a separate encrypted `.blob` file.
- The vault folder only contains encrypted files (`history.vault`, `*.blob`) plus a plain `About this folder.txt`. Opening the encrypted files shows unreadable data. That's expected: your clips are visible only inside ClipoMac.
- Clips are decrypted only in memory, when you open the history.
- If the Keychain key is denied or missing, ClipoMac **never overwrites** your existing history. It shows Retry and Reset vault buttons instead.
- **Reset vault** deletes the folder and the key. There is no way to undo it.
- Anything in your clipboard is still visible to other apps while it's on the clipboard. Encryption protects the saved history at rest.

## Project layout

```
Package.swift
Resources/Info.plist          LSUIElement = menu-bar-only app
Sources/ClipoMac/
  ClipoMacApp.swift          entry point, preference keys
  AppDelegate.swift           status item, panel, keyboard, auto-paste
  ClipStore.swift             clipboard monitoring, limits, encrypted persistence
  Vault.swift                 Keychain key + AES-GCM
  ClipItem.swift              data model
  HotKey.swift                global ⇧⌘V shortcut (Carbon)
  ClipPanel.swift             translucent drop-down panel
  ContentView.swift           history list, rows, footer
  SettingsView.swift          settings page
  Release, Updates.swift      asks GitHub for the newest version
  Maker.swift                 the "Developed by App4Arc" card
  Pictures.swift              pictures of the windows for checks (debug builds only)
  SetupWizard.swift           install assistant UI
  Installer.swift             copies the app into Applications
  StorageLocation.swift       vault folder choice
build.sh
```
