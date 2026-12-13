# NEXUS · Native Mobile App

A React Native / Expo application for Onur's personal learning system. This source is intended for a private repository and personal device installation; it is not an App Store submission.

## What is implemented
- Native feed, chapters, reading screen, compact highlighter, offline capture and progress, English Vault with contextual English sentence definitions and Turkish meanings, English Academy quizzes, speaking playback.
- Bundled initial learning library and curated definitions; no personal records or credentials included.
- Existing private NEXUS data can be synchronized through a persistent authenticated WebView bridge. The learning screens themselves are native React Native components. Connect uses the existing ChatGPT authentication flow; compatibility with the physical iPhone and cloud sign-in must be tested. The app works with bundled data offline, and unknown vocabulary awaits the tutor after synchronization.
- Local records are cached between app launches. Pending changes are synced when connected. The server still controls personalised daily research and tutor updates.

## Build (GitHub Actions, private repository)
Upload all files including the hidden .github directory to a new private repository. Select **Actions → Build NEXUS installation packages → Run workflow**. GitHub's hosted Windows-independent macOS and Ubuntu runners produce an unsigned iPhone IPA and a bundled Android APK respectively. Free GitHub plan hosted-minute limits apply, and a repository may require enabling Actions. Builds need to pass before an installation package can be provided. This source is not itself an IPA or APK.

## iPhone installation from Windows
Use AltStore Classic from **https://altstore.io/**, following the official Windows setup instructions at https://faq.altstore.io/altstore-classic/how-to-install-altstore-windows. Use the successful iPhone build's IPA artifact to sideload through AltStore, which handles personal Apple account signing. Do not share Apple credentials with other people. A free Personal Team profile expires after seven days; refresh regularly in AltStore. Developer Mode may be required. An unsigned IPA is not directly installable by tapping it on an iPhone.

## Android installation
Download the successful Android artifact, extract the APK, and install on the Samsung tablet. Android may prompt for permission for that download source. Only install the APK that matches the successful NEXUS build.

## Validation
The source is prepared for a remote native build; local workspace is Linux without Xcode or Android SDK. No native binary has been compiled/tested here. Cloud authentication, native build, and real device interaction require verification after build.
