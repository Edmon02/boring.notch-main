## TheBoringNotch
![TheBoringNotch Build & Test](https://github.com/TheBoredTeam/boring.notch/actions/workflows/cicd.yml/badge.svg)

<img width="150" src="https://github.com/user-attachments/assets/e96f6110-ffad-4d8b-a02d-ead87b7edbe1" />

## Download
<a href="https://github.com/TheBoredTeam/boring.notch/releases/latest/download/boringNotch.dmg" target="_self"><img width="200" src="https://www.adviksoft.com/blog/wp-content/uploads/2023/09/editor_download_mac.png" /></a>

> [!WARNING]
> We don't have an Apple Developer account yet. The application will show a popup on first start. Click **Okay**, then, go to **Settings / Privacy & Security** and scroll down until you see a button called **Open anyway**. You'll only have to do this once.

## Website
> [!NOTE]
> Hey There 👋 We have a new website at https://theboring.name! Go check it out for stuff like:
> - All current bugs
> - People's opinions about Boring.Notch
> - All current features 
> - Q&A answers

## Star History

[![Star History Chart](https://api.star-history.com/svg?repos=TheBoredTeam/boring.notch&type=Timeline)](https://star-history.com/#TheBoredTeam/boring.notch&Timeline)

## Buy us a coffee!

<a href="https://www.buymeacoffee.com/jfxh67wvfxq" target="_blank"><img src="https://cdn.buymeacoffee.com/buttons/v2/default-red.png" alt="Buy Me A Coffee" style="height: 60px !important;width: 217px !important;" ></a>

## Join our Discord Server (new)

<a href="https://discord.gg/GvYcYpAKTu" target="_blank"><img src="https://iili.io/28m3GHv.png" alt="Join The Boring Server!" style="height: 60px !important;width: 217px !important;" ></a>

## Preview

https://github.com/user-attachments/assets/19b87973-4b3a-4853-b532-7e82d1d6b040

Welcome to **Boring.Notch**, the coolest way to make your MacBook's notch the star of the show! Forget about those boring status bars—our notch turns into a dynamic music control center, complete with a snazzy visualizer and all the music controls you need. It's like having a mini concert right at the top of your screen!


### Icon credits: [@maxtron95](https://github.com/maxtron95)
### Website credits: [@himanshhhhuv](https://github.com/himanshhhhuv)

## 🚀 Getting Started

### Prerequisites

- **A MacBook**: With a boring notch (Not Needed).
- **macOS 14.2 or later**: If you’re not on the latest macOS, we might need to send a search party.
- **Xcode 15.0 or later**: This is where the magic happens, so make sure it’s up-to-date.

### Installation

1. **Clone the Repository**:
   ```bash
   git clone https://github.com/TheBoredTeam/boring.notch.git
   cd boring.notch
   ```

2. **Open the Project in Xcode**:
   ```bash
   open boringNotch.xcodeproj
   ```

3. **Build and Run**:
    - Select your target device (MacBook—you do have one, right?).
    - Click the "Run" button or press `Cmd + R`. Watch the magic unfold!

## 🎸 Usage

- Launch the app, and voilà—your notch is now the coolest part of your screen.
- Hover over the notch to see it expand and reveal all its secrets.
- Use the controls to manage your music like a rockstar.

## 📋 Roadmap
- [x] Proper notch sizing and animations 📐
- [x] Delayed notch opening ⏲️
- [x] Charging indicator and current percentage 🔋
- [x] Playback live activity 🎧
- [x] Calendar integration 📆
- [x] Customizable gesture control 👆🏻
- [x] Shelf functionality with AirDrop 📚
- [ ] Extension system 🧩
- [ ] Clipboard history manager 📌 `Extension`
- [ ] System HUD replacements (volume, brightness, backlight) 🎚️💡⌨️ `Extension`
- [ ] Download indicator of different browsers (Safari, Chromium browsers, Firefox) 🌍 `Extension`
- [ ] Customizable function buttons 🎛️
- [ ] Layout customization options 🛠️
- [ ] Notch sizing customization, finetuning on different display sizes 🖥️
- [ ] App switcher 🪄
- [ ] Notifications (under consideration) 🔔

## 🧩 Extensions
> [!NOTE]
> We’re hard at work on some awesome extensions! Stay tuned, and we’ll keep you updated as soon as they’re released.

## 🤝 Contributing

We’re all about good vibes and awesome contributions! Here’s how you can join the fun:

1. **Fork the Repo**: Click that shiny "Fork" button and make your own version.
2. **Clone Your Fork**:
   ```bash
   git clone https://github.com/{your-name}/boring.notch.git
   # Replace {your-name} with your GitHub username
   ```
3. **Make sure to use `dev` branch as base.**
4. **Create a New Branch**:
   ```bash
   git checkout -b feature/{your-feature-name}
   # Replace {your-feature-name} with a descriptive and concise name for your branch
   # It is best practice to use only alphanumeric characters, write words in lowercase
   # and seperate words with a single hyphen
   ```
5. **Make Your Changes**: Add that feature or fix that bug.
6. **Commit Your Changes**:
   ```bash
   git commit -m "insert descriptive message here"
   ```
7. **Push to Your Fork**:
   ```bash
   git push origin feature/{your-feature-name}
   # Remember to replace {your-feature-name} with the name you chose
   ```
8. **Create a Pull Request**: Head to the original repository and click on "New Pull Request." Fill in the required details, **make sure the base branch is set to `dev`**, and submit your PR. Let’s see what you’ve got!

## 📝 License

This work is licensed under the Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International License. To view a copy of this license, visit http://creativecommons.org/licenses/by-nc-nd/4.0/.

## 🎉 Acknowledgments

We would like to express our appreciation to the developers of [NotchDrop](https://github.com/Lakr233/NotchDrop), an open-source project that has been instrumental in developing the "Shelf" feature in Boring.notch. Special thanks to Lakr233 for their contributions to NotchDrop and to [Hugo Persson](https://github.com/Hugo-Persson) for integrating it into our project.

- **SwiftUI**: For making us look like coding wizards.
- **You**: For being awesome and checking out **boring.notch**!

## 🔧 Fork Additions (Edmon02)

This fork adds an optional iPhone-style system volume slider inside the expanded notch music player.

Features:
- Live-synced system volume (updates with hardware keys)
- Subtle animated drag state
- Toggle in Settings → Media → "Show volume slider" (enabled by default)

Attribution: Implemented in August 2025 by @Edmon02 with assistance from GitHub Copilot.
