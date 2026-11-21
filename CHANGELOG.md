# Changelog

## CodeMi Helper 0.5.0, released November 21, 2026

- **Keeps itself up to date:** from 0.5.0 on, new helper versions install on their own (shortly after a release), only when they're signed with the MannyD Labs update key and match the signed checksum. Helpers 0.4.x need one last update from the CodeMi app; the next CodeMi update offers it on the computer's card.
- **Back on after the computer restarts:** the helper remembers that Remote Control was on, so it turns it back on after the computer (or the helper) restarts. Before, it only did that when Kimi Code itself restarted.
- **Update alerts aren't lost:** if the helper is briefly offline when Kimi Code finishes downloading an update, the alert goes out as soon as it's back.
- **Windows:** no longer pings the relay nonstop (helpers 0.4.0–0.4.3 sent the next ping as soon as a reply arrived), and closes its connection cleanly before reconnecting.

## 1.2, released November 6, 2026

- **Kimi Code updates:** each computer shows its Kimi Code version. When an update is ready, tap Install Now and CodeMi restarts Kimi Code, installs it and turns Remote Control back on. Read What's New first, or choose Later.
- **Update notifications:** CodeMi can tell you when a Kimi Code update is ready, with Install Now right in the notification.
- **Keep Remote Control on:** turns Remote Control back on by itself after Kimi Code updates or restarts. On by default, per computer.
- **Kimi usage:** your 5-hour, weekly and monthly limits, with reset times, on each computer.
- Needs CodeMi Helper 0.4.2; CodeMi offers the update on the computer's card.

## 1.1, released November 3, 2026

- **App Lock:** lock CodeMi with Face ID, Touch ID or your passcode, asked right away or after 1, 3, 5 or 10 minutes away. While it's on, CodeMi also hides its screen in the app switcher. Turn it on in Computers.
- **Fits large text:** the buttons on a computer's card wrap onto two lines at big text sizes instead of squeezing together.
- **New home:** [mannydlabs.com/codemi](https://mannydlabs.com/codemi), linked from About.
- **More from MannyD Labs:** About links to [Remote Keeper for Claude Code](https://apps.apple.com/us/app/remote-keeper-for-claude-code/id6829386828), a free app that turns Remote Control back on for Claude Code sessions.

## 1.0 (iPhone, iPad and iPhone Duo), released November 2, 2026

The first release, [now on the App Store](https://apps.apple.com/us/app/codemi-kimi-code-remote/id6828491801).

- **Remote for Kimi Code:** full-screen, edge-to-edge remote for the Kimi Code agent on your Mac or PC.
- **Connect in seconds:** scan Kimi Code's QR code or paste its Remote Control link.
- **Every computer, every account:** link several computers and Kimi accounts, each with its own saved sign-in. Label accounts Work, Personal or Hobby. Syncs through iCloud.
- **iPad:** Desktop and Two Computers layouts in landscape, hardware keyboard and mouse/trackpad support.
- **iPhone Duo:** mini laptop mode with a built-in keyboard, unfolded Chat/Desktop/Two layouts, and a cover-screen layout.
- **CodeMi Helper (optional):** turn Remote Control back on with one tap, on Mac and Windows.

## CodeMi Helper

- **0.4.2:** Install Now no longer gets stuck on Kimi Code's "Quit Kimi Code?" question: the helper turns Remote Control off first so Kimi Code can quit, then turns it back on after the update.
- **0.4.1:** Kimi Code version, update checks, Install Now, Keep Remote Control on, and update notifications (Mac and Windows).
- **0.4.0:** Kimi plan usage (5-hour, weekly, monthly) on each computer.
- **0.3.2:** stays connected: notices a dropped connection (after sleep or a network change) and reconnects by itself. On Windows it keeps running when Kimi Code quits or updates. Can be unlinked from one device or uninstalled from the computer for all devices. The installer only links your device when the helper is already up to date.
- **0.3.1:** removing the helper from one device only unpairs that device; the helper keeps working for your others.
- **0.3.0:** works with several iPhones and iPads at once (up to 8).
- **0.2.1:** first public helper for macOS and Windows.
