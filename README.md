# SevenElevenFix 🥤
### Disable MobileProtect in 7-Eleven! (iOS 16.0+)

---

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="SevenElevenFixIconDark.png">
    <img src="SevenElevenFixIconLight.png" width="280" alt="SevenElevenFix icon" style="border-radius: 18px;">
  </picture>
</p>

---

## Compatibility

Supports **rootless jailbreaks** on iOS 16.0 and later (7-Eleven requires iOS 16.0+). Tested on **iOS 17.0 with Dopamine**.

Download from **[Releases](https://github.com/shalamand3r/SevenElevenFix/releases)** or **[Add my Sileo Repo](https://shalamand3r.github.io)**

---

## How it works

Disables `MobileProtect` constructors (`__DATA,__mod_init_func`) and `+load` methods (`__DATA,__objc_nlclslist`) at launch in 7-Eleven (`com.sei.sherman`).

### Signing in on iOS 16.0–17.3.1

Apple didn't include Sectigo's R46/E46 root certificates in the iOS trust store until iOS 17.4, so signing in on iOS 16.0–17.3.1 fails unless you install and trust both official roots from Sectigo:

- [Sectigo Public Server Authentication Root R46](http://crt.sectigo.com/SectigoPublicServerAuthenticationRootR46.crt) (`SHA-256: 7bb647a62aeeac88bf257aa522d01ffea395e0ab45c73f93f65654ec38f25a06`)
- [Sectigo Public Server Authentication Root E46](http://crt.sectigo.com/SectigoPublicServerAuthenticationRootE46.crt) (`SHA-256: c90f26f0fb1b4018b22227519b5ca2b53e2ca5b3be5cf18efe1bef47380c5383`)

1. Download both `.crt` files in Safari on your device.
2. Install both profiles in **Settings → General → VPN & Device Management**.
3. Enable full trust for both in **Settings → General → About → Certificate Trust Settings**.

*(Note: `crt.sectigo.com` only serves plain HTTP, so check the SHA-256 fingerprints above if you want to verify them. Certificates are not bundled here.)*

---

## Build

```sh
./build.sh
```

Produces `SevenElevenFix.dylib` (`arm64` + `arm64e`, ad-hoc signed with `ldid`). Copy `SevenElevenFix.dylib` and `SevenElevenFix.plist` to `/var/jb/Library/MobileSubstrate/DynamicLibraries/`.

---

<p align="center">
  <a href="https://github.com/shalamand3r/SevenElevenFix/releases"><img src="https://img.shields.io/github/downloads/shalamand3r/SevenElevenFix/total?style=plastic&logo=github&label=Downloads&color=f88b1b"></a>
  <a href="https://ko-fi.com/shalamand3r"><img src="https://img.shields.io/badge/Support%20me-ff5e5b?style=plastic&logo=kofi&labelColor=555" alt="Support me on Ko-fi"></a>
</p>
