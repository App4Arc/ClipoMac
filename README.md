<div align="center">

<img src=".github/readme/icon.png" width="104" alt="">

# ClipoMac

**Clipboard history for your Mac, encrypted on disk.**

<a href="https://clipomac.app4arc.com/download"><img src=".github/readme/download.svg" height="40" alt="Download ClipoMac"></a>
<a href="https://clipomac.app4arc.com"><img src=".github/readme/try.svg" height="40" alt="Try ClipoMac in your browser"></a>

<a href="https://clipomac.app4arc.com"><img src=".github/readme/demo.webp" width="680" alt="Copied things fly into ClipoMac's list, and a click pastes one again"></a>

</div>

<table>
  <tr>
    <td width="50%" valign="top"><img src=".github/readme/lock.webp" width="100%" alt="A lock with encrypted text beside it"><br><b>Locked until you open it</b><br>Every clip is encrypted. The key stays in your macOS Keychain.</td>
    <td width="50%" valign="top"><img src=".github/readme/dots.webp" width="100%" alt="A password turned into dots"><br><b>Passwords stay out</b><br>Anything a password manager marks as secret is skipped.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src=".github/readme/keys.webp" width="100%" alt="The keys Shift, Command and V"><br><b>Three keys away</b><br>Press ⇧⌘V in any app and pick with the arrow keys.</td>
    <td width="50%" valign="top"><img src=".github/readme/pin.webp" width="100%" alt="A list with one pinned clip"><br><b>Pin what you reuse</b><br>Old clips clear out by themselves. Pinned ones stay.</td>
  </tr>
</table>

## Install

<img src=".github/readme/install.webp" width="100%" alt="1. Double-click Install ClipoMac. 2. In System Settings, Privacy and Security, click Open Anyway. 3. Follow the setup assistant.">

You need macOS 13 Ventura or later. macOS blocks ClipoMac the first time because Apple hasn't checked it. Close that message, then open **System Settings > Privacy & Security**, scroll down and click **Open Anyway**.

## Keys

| Press | To |
| :---: | --- |
| <kbd>⇧</kbd> <kbd>⌘</kbd> <kbd>V</kbd> | Open ClipoMac from any app |
| <kbd>↑</kbd> <kbd>↓</kbd> then <kbd>↩</kbd> | Choose a clip and use it |
| <kbd>⌘</kbd> <kbd>1</kbd> to <kbd>9</kbd> | Use one of the first nine |
| <kbd>⌘</kbd> <kbd>P</kbd> | Pin or unpin |
| <kbd>⌘</kbd> <kbd>⌫</kbd> | Delete |

## Good to know

<details><summary><b>New versions</b></summary><br>

ClipoMac asks GitHub every six hours whether there is a new version. If there is, macOS shows a message and ClipoMac shows a **Download** button. Open the new file and click through the assistant; your clips and settings stay. You can turn this off in Settings.

</details>

<details><summary><b>What macOS asks you</b></summary><br>

- **Keychain:** click **Always Allow**, so ClipoMac can use its encryption key.
- **Accessibility:** only if you turn on "Paste after picking".

After an update macOS can ask again, because ClipoMac isn't signed with a paid Apple account.

</details>

<details><summary><b>Your privacy</b></summary><br>

Your clips never leave your Mac. The only thing ClipoMac asks the internet is which version is the newest, and it says nothing about you. More in [SECURITY.md](SECURITY.md).

</details>

<details><summary><b>For developers</b></summary><br>

How to build ClipoMac, and what each file does, is in [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md).

</details>

<div align="center">
<br>

<a href="https://app4arc.com"><img src=".github/readme/app4arc.svg" width="44" alt=""></a>

**Developed by [App4Arc](https://app4arc.com)**

[app4arc.com](https://app4arc.com) · [mail@app4arc.com](mailto:mail@app4arc.com) · [Privacy](https://app4arc.com/privacy)

</div>
