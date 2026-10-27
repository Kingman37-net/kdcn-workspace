# Tor Browser Guide

## Purpose

Tor Browser routes browser traffic through the Tor network to provide
privacy protections and help users access information where censorship
or network restrictions exist.

Official website:
https://www.torproject.org/

Android installation guide:
https://support.torproject.org/tor-browser/getting-started/installing/

## Importance to KDCN

Tor Browser can support privacy research, censorship-resistance
research, and examination of publicly accessible websites.

It is not a replacement for secure development practices or
authorization when performing security testing.

## Installation

1. Open the official Tor Project installation guide.
2. Select the Android installation method recommended by the project.
3. Verify the publisher and download source.
4. If using an APK, follow the project's signature-verification
   instructions when verification material is provided.
5. Install the verified application.
6. Open Tor Browser and connect to the Tor network.

## Important distinction: signature files

A file containing an ASCII-armored PGP signature is not automatically
a public key.

An `.asc` signature must be verified using the correct downloaded
artifact, the appropriate public key, and trusted key information.
A filename alone does not establish authenticity.

## Privacy limitations

- Tor does not make every online activity anonymous.
- Logging into an identifiable personal account can reveal identity.
- Downloaded files can expose information when opened externally.
- Tor Browser does not automatically route Termux or other apps
  through Tor.
- HTTPS remains important when communicating with ordinary websites.

## KDCN usage policy

Use Tor for lawful browsing, privacy research, and authorized testing.
Do not treat access to a website as permission to test its security.

## New-device checklist

- [ ] Install the official application.
- [ ] Confirm that it opens.
- [ ] Connect to the Tor network.
- [ ] Review security settings.
- [ ] Confirm that sensitive browsing practices are appropriate.
