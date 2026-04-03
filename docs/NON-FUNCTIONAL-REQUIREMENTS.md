# ScreenShield Non-Functional Requirements

**Document:** NON-FUNCTIONAL-REQUIREMENTS.md  
**Product:** ScreenShield  

## 1. Privacy & Security (NFR-100)
- **NFR-101 (Zero-Knowledge):** No analytics regarding which apps a user blocks or uses shall ever be collected.
- **NFR-102 (OS Sandbox):** The app must strictly adhere to the sandboxing rules of Apple's FamilyControls and Android's UsageStats.

## 2. Performance & Resilience (NFR-200)
- **NFR-201 (Instant Shield):** The block screen must appear instantly (<100ms) when a restricted app is launched.
- **NFR-202 (Anti-Kill):** On Android, the app must run a sticky foreground service to prevent the OS from killing the blocker.

## 3. Reliability (NFR-300)
- **NFR-301 (Offline):** 100% functionality must be available without Wi-Fi. The block schedules must run based on the local system clock.