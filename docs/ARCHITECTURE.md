# ScreenShield Architecture

**Document:** ARCHITECTURE.md  
**Product:** ScreenShield  
**Publisher:** Heldig Lab  

## Architectural Principles & Competitive Edge

- **Strictly No Backend:** The app operates entirely offline. We do not want, need, or accept the liability of knowing which apps the user uses.
- **Deep OS Integration:** Uses Apple's `FamilyControls` (Screen Time API) and Android's `UsageStatsManager`/Accessibility Services to natively block apps at the system level.
- **One Price Forever:** A $14.99 one-time non-consumable purchase via RevenueCat.

## System Context

```mermaid
flowchart TD
    A[Expo / React Native UI] --> B[SQLite - Local Schedules]
    A --> C[Native Modules: Apple FamilyControls]
    A --> D[Native Modules: Android Accessibility]
    A -.->|Anonymous sync| E[RevenueCat SDK]
    B --> F[schedules table]
```

## High-Level Component Model

### Client Layer
- **Zustand:** Global state for active blocking sessions and premium status.
- **SQLite (expo-sqlite):** Stores the user's customized schedules and selected app identifiers.
- **Native Bridges:** Critical for this app. We must write custom Swift/Kotlin to interface with the OS-level blocking mechanisms since standard Expo cannot do this out-of-the-box.

### Platform Risk

The architecture depends on Apple's `FamilyControls` framework for iOS app blocking. This framework requires the `com.apple.developer.family-controls` entitlement, which Apple rarely grants to third-party developers. **This is a hard blocker for the iOS build.**

Without this entitlement:
- The custom Swift native bridge for `FamilyControls` cannot function.
- The app cannot enforce OS-level blocks on iOS.
- The core value proposition (blocking apps at the system level) is impossible on iOS.

The entitlement must be requested and approved by Apple before any iOS native module development begins. If denied, fallback strategies (VPN-based blocking, Focus Mode Shortcuts integration, or notification-only reminders) must be evaluated — each with significant architectural implications. See SPEC.md "Platform Risks & Blockers" for full fallback details.

On Android, the `UsageStatsManager` and Accessibility Services approach does not require a special entitlement and can proceed independently.

### RevenueCat Integration

**SDK:** `react-native-purchases` (RevenueCat React Native SDK)
**Authentication:** Anonymous App User IDs (no account creation required)

#### Product Configuration

| Platform | Product ID | Type | Price |
|----------|-----------|------|-------|
| iOS | `screenshield_premium` | Non-Consumable | $14.99 |
| Android | `screenshield_premium` | Non-Consumable | $14.99 |

#### Entitlements

| Entitlement | Grants Access To |
|------------|-----------------|
| `premium` | Unlimited schedules (free tier limited to 1), custom Friction Tasks (Math, Long Typing), Strict Mode (impossible to bypass the block even with a task until the time is up) |

#### Implementation Flow

1. **App Launch:** Initialize RevenueCat SDK with anonymous user ID. Check entitlement status from cache.
2. **Paywall Display:** Show paywall when user hits free-tier limit. Fetch offerings from RevenueCat (falls back to cached offerings if offline).
3. **Purchase:** Call `purchasePackage()`. RevenueCat handles receipt validation with Apple/Google servers.
4. **Verification:** On success, RevenueCat updates entitlement. App checks `customerInfo.entitlements.active['premium']`.
5. **Restore:** "Restore Purchases" button calls `restorePurchases()`. Essential for users reinstalling or switching devices.
6. **Offline Fallback:** RevenueCat caches entitlement status locally. Premium access persists offline after initial verification. Cache TTL: 25 hours (RevenueCat default). If cache expires while offline, maintain last-known premium status until next successful server check.

#### Error Handling

- **Purchase cancelled:** No action. Return to paywall.
- **Purchase failed:** Show "Purchase couldn't be completed. Please try again." Do not retry automatically.
- **Network error during restore:** Show "Couldn't reach the App Store. Check your connection and try again."
- **Receipt validation failed:** Log error. Show generic "Something went wrong" message. Do not grant premium.

### The "No Backend" Reality
- There are no cloud analytics measuring "time saved." All statistics are calculated locally by diffing the start/end times of blocks.