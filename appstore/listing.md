# Blackout Power Planner — App Store Connect listing pack (PREPARED, not submitted)

Copy mirrors the staged Google Play listing for the same app (source:
`/home/hatch/workspace/google-play-apps/blackout-power-planner/release/listing/listing-text.md`),
with store wording adapted for the App Store. Pricing parity verified
2026-12-08 from the shipped core + BUILD-RECORD: FREE + $0.99 `pro_unlock`.

## Identity
- **Name:** `Generator Runtime: Blackout` (27)
- **Subtitle:** `Generator & battery runtime` (27)
- **Bundle ID:** com.mergifystudios.blackoutpowerplanner
- **SKU:** blackout-power-planner-ios
- **Categories:** Utilities / House & Home (Play: Tools, secondary House & Home)
- **Price:** Free app + one $0.99 non-consumable IAP `pro_unlock` (StoreKit product submitted with the version; paywall screenshot in the review pack). No subscriptions.
- **Age rating:** expected 4+ (questionnaire at submission; no objectionable content).

## Promotional text (170 chars)
How long will your generator or power station actually run? Honest runtime math — fuel burn by real load, battery usable energy, surge warnings, and a shed-first planner.

## Description
When the grid goes down, two questions matter: what can your generator or battery power station actually run, and for how long? Blackout Power Planner answers both with honest engineering math — not nameplate fantasy.

**Build your plan**
- Pick from a 48-appliance library with published typical wattage ranges, surge (starting) watts, and duty cycles — fridges and pumps cycle, and the math treats them that way.
- Add your generator (inverter or conventional, gasoline / propane / diesel) or your battery power station (LiFePO₄, lithium-ion, or lead-acid).
- See runtime per tank or per charge, fuel per day and for 72 hours, and clear warnings when a motor's starting surge would trip your unit.

**Math you can check**
- Fuel burn follows your actual load fraction (a published fit to Honda and Champion manufacturer figures) — never a flat "gallons per hour" guess. Burns are shown with a ±15% band.
- Battery runtime uses usable energy after depth-of-discharge and inverter-efficiency losses — never naive watt-hours ÷ watts.
- Solar input is credited conservatively (panels × sun hours × 80%), with a separate check that the battery alone covers the night.
- Every method is documented inside the app under "How the math works." Your appliance labels and equipment manuals always win.

**Free vs Pro**
Free: one full home profile and all the core runtime math — no load limits, no crippled answers.
Pro ($0.99, one time, no subscription): unlimited home profiles, the full appliance library, fuel-cost projections for 24 / 48 / 72-hour outages, the shed-first planner (what to drop, in what order, to hit your target runtime — essentials are never suggested), and a printable outage plan export.

**Safety built in**
The plan view carries published U.S. Consumer Product Safety Commission / CDC generator safety guidance — outdoor use only, 20 feet from the house, carbon-monoxide alarms. Read it before you need it.

**Private by design**
Everything runs offline on your device. No account, no ads, no tracking, no data collection. Your plans never leave your phone.

Planning estimates from published manufacturer and U.S. DOE figures. This app is a planning and education tool; it does not replace your equipment manuals or local codes.

## Keywords (100 chars)
generator,runtime,battery,power station,outage,blackout,fuel,inverter,solar,emergency prep

## URLs
- **Privacy Policy URL:** https://mergifystudios.com/ (fleet site; app privacy page where published — Play listing ships Data Safety "no data collected"; privacy-policy.md staged with the Play listing)
- **Support URL:** https://mergifystudios.com/ (fleet site; app page where published)

## App Privacy label
Data Not Collected — the app is fully on-device (localStorage only), no
accounts, no analytics, no network permission in the shipped core. Declare
"Data Not Collected" at submission.

## App Review Information
- **Sign-in required:** No.
- **Notes:** see the app's BUILD-RECORD-IOS.md for the bridge surface and
  the iOS cuts applied to the core. The Blackout Bible card in the Plan
  view is display-only text (no tappable outbound link), same as Android.
