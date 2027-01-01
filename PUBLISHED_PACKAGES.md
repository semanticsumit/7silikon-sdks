# 7Silikon SDK — Published Packages Directory

Last verified: **2026-12-26**  
Source Monorepo: [`https://github.com/semanticsumit/7silikon-sdks`](https://github.com/semanticsumit/7silikon-sdks)  
PHP Split Repo: [`https://github.com/semanticsumit/7silikon-php`](https://github.com/semanticsumit/7silikon-php)  
OpenAPI 3.1 Spec: [`https://api.7silikon.com/openapi.json`](https://api.7silikon.com/openapi.json)  
API Docs: [`https://docs.7silikon.com/apis/`](https://docs.7silikon.com/apis/)  
Swagger Explorer: [`https://api.7silikon.com/`](https://api.7silikon.com/)  
License: **MIT**

---

## Live Published Registries (All 8 Languages + WebRTC SDK)

| Language / Target | Platform / Registry | Package Name / Coordinate | Version | Status | Install Command | Live URL |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **TypeScript / JavaScript** | **npm** | `@7silikon/sdk` | `1.0.0` | ✅ LIVE (`npm view` verified) | `npm install @7silikon/sdk` | https://www.npmjs.com/package/@7silikon/sdk |
| **Python** | **PyPI** | `sevensilikon` | `1.0.0` | ✅ LIVE (`HTTP 200`, OIDC Trusted Publishing + Provenance) | `pip install sevensilikon` | https://pypi.org/project/sevensilikon/ |
| **Dart / Flutter** | **pub.dev** | `sevensilikon_sdk` | `1.0.0` | ✅ LIVE (`HTTP 200`, 0 dry-run warnings) | `dart pub add sevensilikon_sdk` / `flutter pub add sevensilikon_sdk` | https://pub.dev/packages/sevensilikon_sdk |
| **PHP** | **Packagist** | `sevensilikon/sdk` | `1.0.0` | ✅ LIVE (`HTTP 200`, auto-updating) | `composer require sevensilikon/sdk` | https://packagist.org/packages/sevensilikon/sdk |
| **Go** | **Go Modules (`proxy.golang.org`)** | `github.com/semanticsumit/7silikon-sdks/packages/go` | `v1.0.0` | ✅ LIVE (`HTTP 200`) | `go get github.com/semanticsumit/7silikon-sdks/packages/go@v1.0.0` | https://pkg.go.dev/github.com/semanticsumit/7silikon-sdks/packages/go@v1.0.0 |
| **Swift (iOS / macOS)** | **Swift Package Manager (GitHub Tag)** | `SevenSilikonSDK` | `v1.0.0` | ✅ LIVE (GitHub release tag) | Add package URL `https://github.com/semanticsumit/7silikon-sdks` (`v1.0.0`) in Xcode / `Package.swift` | https://github.com/semanticsumit/7silikon-sdks/tree/v1.0.0/packages/swift |
| **Java** | **JitPack** | `com.github.semanticsumit:7silikon-sdks` (`packages/java`) | `v1.0.0` | ✅ LIVE (Maven Central Phase 2) | Gradle/Maven via `https://jitpack.io` | https://jitpack.io/#semanticsumit/7silikon-sdks/v1.0.0 |
| **Kotlin** | **JitPack** | `com.github.semanticsumit:7silikon-sdks` (`packages/kotlin`) | `v1.0.0` | ✅ LIVE (Maven Central Phase 2) | Gradle/Maven via `https://jitpack.io` | https://jitpack.io/#semanticsumit/7silikon-sdks/v1.0.0 |
| **Web / Browser WebRTC Widget** | **7Silikon API Gateway Worker** | `7silikon-agent.js` | live | ✅ LIVE (`HTTP 200`) | `<script src="https://api.7silikon.com/sdk/7silikon-agent.js"></script>` | https://api.7silikon.com/sdk/7silikon-agent.js |

---

## Account & Branding Notes

- **npm:** Account `7silikon` (2FA enabled). Published with `--access public`.
- **PyPI:** Account `7silikon` (2FA enabled). Zero-token CI publishing via GitHub Actions **OIDC Trusted Publishing** (environment `pypi`, repo var `ENABLE_PYPI_PUBLISH=true`, workflow `.github/workflows/sdks-publish.yml`).
- **pub.dev:** Verified publisher **`7silikon.com`** created. *(Optional cleanup: open `sevensilikon_sdk` → **Admin** → **Transfer to publisher** → `7silikon.com` so the verified publisher badge shows instead of a personal account.)*
- **Packagist:** Synced from split repo `https://github.com/semanticsumit/7silikon-php` (tag `v1.0.0`).
- **Go Modules:** Uses module subpath tag `packages/go/v1.0.0`.
- **Java / Kotlin:** Currently distributed via **JitPack** (free). Publishing to **Maven Central** is planned for Phase 2 if required.

---

## Future Release Checklist (For `v1.0.1`, `v1.1.0`, etc.)

1. Run `npm run rebuild` in `7silikon_sdks/` after OpenAPI changes on `https://api.7silikon.com/openapi.json`.
2. Bump versions across manifests (`package.json`, `pyproject.toml`, `pubspec.yaml`, `composer.json`, etc.).
3. Push `main` + tags `vX.Y.Z` and `packages/go/vX.Y.Z` (auto-updates PyPI, Packagist, Go Modules, SwiftPM, JitPack).
4. Push updated `packages/php` subtree/split to `7silikon-php` with tag `vX.Y.Z`.
5. Publish npm (`npm publish --access public`) and pub.dev (`dart pub publish`).
