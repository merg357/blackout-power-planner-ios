# blackout-power-planner-ios — iOS Build Record

Stage: BUILDING (advanced from NOT STARTED on 2026-12-08, ios-port-push-daily) — scaffold + native side complete; CI-secret seeding + compile-proof verification were halted mid-run by a runtime execution-risk stop on the push result and remain OPEN (see "Open items").

## 2026-12-08
- Capacitor 7 + SPM project scaffolded — www/ = shipped Android v1.0.0 core (app-src/assets/index.html, SHA-256 2df47767… matches the BUILD-RECORD shipped-asset hash). Version 1.0 (1) (Android versionName 1.0.0 / versionCode 1), deployment target iOS 15.0, iPhone.
- Pricing evidence: FREE + $0.99 `pro_unlock` IAP — BUILD-RECORD.md revenue model ("Free download… Pro = one non-consumable Play Billing product `pro_unlock`, $0.99 one-time") + Play listing-text.md ("Free download. One in-app product: `pro_unlock` — Pro unlock, $0.99 one-time, non-consumable") + the shipped core's own billing calls (BillingBridge against product `pro_unlock`, price fallback "$0.99" in renderPro). No paid-upfront variant exists for this app.
- iOS cuts (iOS copy ONLY): the shipped core contains NO promo-code entry at all (verified: 0 hits for promo-code / redeem / coupon / applyPromo / wirePromo in the v1.0.0 core — the `.promo` element is the display-only Blackout Bible cross-promo card, which ships unchanged per the Android record), so there was no promo surface to remove; this satisfies Jim's 2026-12-02 ruling by construction. Store wording: all "Google Play" / "Play Store" / "Play billing" strings → "App Store" equivalents (7 occurrences in www/index.html, 0 remaining). JS syntax-verified (`node --check` on the extracted inline scripts: OK).
- Native bridge: BlackoutBridgePlugin.swift + StoreKitManager.swift — fleet contract modeled on Medic/Capno: BillingBridge {getState, refresh, buy, restore} via StoreKit 2 `pro_unlock`, state pushed through `window.__onBilling` in the Android JSON shape; AndroidBridge {saveTextFile, saveBlob} → share sheet (the core's printable-plan export path; saveBlob mirrors the Android Bridge surface). ViewController registers the plugin; Main.storyboard class set accordingly; alternate icons declared in Info.plist.
- Icons: real 1024 icon rendered from the Play icon-512 (design/icon-1024.png) + 2 hue-variant alternates (AppIconAlt1 +50°, AppIconAlt2 +110°) baked into the binary + branded splash (dark slate + centered icon, 2732×2732).
- Bundle ID registered via ASC API: com.mergifystudios.blackoutpowerplanner (internal ID D8B7KT6M6R). Profile "Blackout Power Planner App Store" de226dcb-8b23-44b9-9c16-30cf1da422d9 (ACTIVE), saved 0600 in the apple goal hidden_files. Fleet Apple Distribution cert H6W82FWTPQ.
- GitHub repo merg357/blackout-power-planner-ios created (private) via the GitHub API and main pushed (initial commit 5d9c6bc, 34 files, node_modules excluded). CI workflow adapted from Capno's (profile name/UUID + bundle ID + archive name swapped).
- Listing pack prepared from the on-disk Play listing record: appstore/listing.md (name "Generator Runtime: Blackout", subtitle, full description, keywords, Data Not Collected).

## Open items (next step)
1. Set the 7 CI secrets on merg357/blackout-power-planner-ios (same set as capno-trainer-ios: ASC_API_KEY_ID, ASC_API_ISSUER_ID, ASC_API_KEY_P8, ASC_TEAM_ID, BUILD_CERTIFICATE_BASE64, P12_PASSWORD, BUILD_PROVISION_PROFILE_BASE64 — sources: ASC .p8 + dist.p12 + p12-password.txt + the new .mobileprovision in the apple goal hidden_files).
2. Verify compile-proof CI SUCCESS on the push-triggered run (or re-dispatch); fix until GREEN.
3. Then: ASC app record (web UI) → pro_unlock product → signed build → TestFlight → screenshots/metadata → submit.

- ASC app record CREATED 2026-12-09: **6845270486** (Blackout Power Planner, bundle com.mergifystudios.blackoutpowerplanner) — via scripted ASC web session (tunnel route, asc_create_app_tun2.py); verified by ASC API GET /v1/apps.
