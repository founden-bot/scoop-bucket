# Scoop bucket of O-mega Enterprise apps

Windows apps made by O-mega Enterprise, Inc., for [Scoop](https://scoop.sh).

## Yap: offline dictation and voice typing for Windows

```powershell
scoop bucket add founden https://github.com/founden-bot/scoop-bucket
scoop install founden/yap
```

Hold a shortcut, speak, and Yap types your words into the app you are using: email, chat, documents, code editors. Speech recognition runs on your PC, so it works offline and your voice never leaves it. 25 languages, your own words and names, spoken punctuation. Windows 10 and 11, x64 and Arm64.

Scoop runs Yap's own installer, which installs it for your Windows account and adds it to the Start menu; Yap then keeps itself up to date. Open it from the Start menu to set it up. Plans and the free try: [yapapp.cc/pricing](https://yapapp.cc/pricing). [Windows setup and Microsoft Store option](https://yapapp.cc/windows?utm_source=github&utm_medium=readme&utm_campaign=windows_offline&utm_content=scoop-setup). After the model downloads, disconnect from the network and open a blank Notepad document. Hold **Ctrl + Windows**, say a new sentence and release both keys. Read the text back before reconnecting.

Yap is also in winget (`winget install -e --id OMegaEnterprise.Yap`), Chocolatey (`choco install yap`) and the [Microsoft Store](https://apps.microsoft.com/detail/9N43FGHT4TWP).

For teams (engineering, medical clinics, law firms, therapy practices), self-serve **Multi-Seat Team Lifetime Bundles** ($267 for 3 seats, $395 for 5 seats, $690 for 10 seats once on Stripe, covering Windows, Mac, iPhone, and Android) are at [yapapp.cc/teams/lifetime](https://yapapp.cc/teams/lifetime?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket&utm_content=teams), alongside [printable IT & compliance procurement kits](https://yapapp.cc/procurement?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket&utm_content=procurement) and [founden-bot/offline-voice-coding-kit](https://github.com/founden-bot/offline-voice-coding-kit).

## How this bucket stays current

Every three hours a workflow reads which Windows release yapapp.cc serves (Yap's own update feed), installs and uninstalls that release with Scoop on a Windows runner, and only then updates `bucket/yap.json` ([Follow Yap releases](.github/workflows/yap-follow.yml), [Yap install test](.github/workflows/yap-test.yml)).


## Try Offline Now or Own Yap Pro Lifetime (No Subscription Required)

- **Try local audio-to-text in your browser (zero install, zero upload):** [yapapp.cc/audio-to-text](https://yapapp.cc/audio-to-text?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket&utm_content=demo)
- **3-Year Offline vs Cloud Dictation Calculator:** [yapapp.cc/calculator](https://yapapp.cc/calculator?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket&utm_content=calculator)
- **Hands-Free RSI & Privacy Playbooks:** [yapapp.cc/playbooks](https://yapapp.cc/playbooks?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket&utm_content=playbooks)
- **Zero-Login Stripe Checkout:** [Own Yap Pro Lifetime ($99 launch through Jan 7, regular $129 once)](https://yapapp.cc/pricing?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket&utm_content=lifetime#prepaid) or [Team Lifetime Packs (3/5/10 seats, VAT/EIN invoice)](https://yapapp.cc/teams/lifetime?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket&utm_content=teams#order)

## Real Product Walkthrough Demos

- [Demo 1 (57s MP4): Local Audio-to-Text, 3-Year Savings Calculator & Voice Coding](https://github.com/founden-bot/offline-voice-coding-kit/releases/download/v1.2.0/yap-offline-voice-coding-mac-demo.mp4)
- [Demo 2 (60s MP4): Privacy Playbooks, Multi-Seat Team Lifetime & Zero-Login Stripe Checkout](https://github.com/founden-bot/offline-voice-coding-kit/releases/download/v1.2.0/yap-private-mac-dictation-teams-demo.mp4)

## Deutsch (DACH / DSGVO) & Português (Brasil & Portugal / LGPD)

- **Deutsch (EUR / CHF):** [Lokaler Browser-Transkribierer (60 Min. frei)](https://yapapp.cc/de/audio-to-text?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket-de) · [DSGVO- & Flugmodus-Nachweis](https://yapapp.cc/de/offline-transcription?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket-de) · [Team-Lifetime-Pakete ab 267 €](https://yapapp.cc/de/teams?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket-de#order)
- **Português (BRL / EUR):** [Transcritor local no navegador (60 min gratis)](https://yapapp.cc/pt/audio-to-text?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket-pt) · [Central LGPD e Modo Aviao](https://yapapp.cc/pt/offline-transcription?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket-pt) · [Pacotes Vitalicios para Equipes a partir de R$ 1.446](https://yapapp.cc/pt/teams?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket-pt#order)

## Yap Pro & Offline Switcher

- **Yap Pro (direct checkout, 10-day free trial):** [$49 first year ($6.90/month or $99 one-time Lifetime launch offer)](https://yapapp.cc/pricing?utm_source=scoop&utm_medium=readme&utm_campaign=scoop-bucket) across Mac, Windows, iPhone, Android, and browser extensions.
- **Switching from Wispr Flow, Superwhisper, MacWhisper, or Dragon?** [Convert your existing word list to `custom-words.json` in your browser](https://yapapp.cc/switch?utm_source=scoop&utm_medium=readme&utm_campaign=scoop-bucket).

## Back-to-Work 2027 & Offline Transcription

- **Back-to-Work 2027 Setup & Offers (Mac, Windows, iPhone, Android):** [yapapp.cc/back-to-work](https://yapapp.cc/back-to-work?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket) ($49 first year, $99 one-time Lifetime, or free 14-day trial with 2 minutes free before creating an account)
- **Free In-Browser Offline Audio Transcription (zero upload, speaker labels):** [yapapp.cc/offline-transcription](https://yapapp.cc/offline-transcription?utm_source=github&utm_medium=readme&utm_campaign=scoop-bucket)

## January 2027 Windows, Mac & Localized EUR/BRL Resources

- **Windows 10/11 offline dictation & Win+H / Voice Access fix guide:** https://yapapp.cc/windows-dictation-not-working (machine-readable catalog: https://yapapp.cc/windows-dictation.json)
- **Interactive Mac & Windows hotkey onboarding & conflict checker (Fn, Ctrl+Win, Right Alt, F9, ISO keyboards):** https://yapapp.cc/setup
- **Free zero-upload browser audio transcriber (60 min/file free, up to 2 GB, 99 languages):** https://yapapp.cc/audio-to-text (catalog: https://yapapp.cc/audio-to-text.json)
- **Privacy-first workflows:** https://yapapp.cc/engineers , https://yapapp.cc/executives , https://yapapp.cc/mac-dictation.json
- **Localized European & Brazilian Windows/Mac pages (direct EUR/BRL Stripe checkout, 10-day trial, Lifetime, 3/5-seat Team Lifetime):** [DE](https://yapapp.cc/de/windows) | [FR](https://yapapp.cc/fr/windows) | [NL](https://yapapp.cc/nl/windows) | [ES](https://yapapp.cc/es/windows) | [IT](https://yapapp.cc/it/windows) | [PT](https://yapapp.cc/pt/windows) | [Teams](https://yapapp.cc/teams/lifetime)
