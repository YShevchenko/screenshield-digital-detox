# ScreenShield Product Spec

## 1. Product Identity

### 1.1 Working Product Name
ScreenShield (Digital Detox Blocker)

### 1.2 Product Category
Mobile utility for productivity and habit-breaking (App Blocking).

### 1.3 Product Type
Privacy-first, offline iOS and Android app utilizing deep OS APIs.

### 1.4 Core Identity Statement
Apple Screen Time is a polite suggestion. ScreenShield is a wall. It acknowledges that addiction is stronger than willpower. When you schedule a focus block, ScreenShield uses native OS controls to completely lock distracting apps. To bypass it early, you must complete an incredibly tedious "Friction Task" (like typing a randomly generated 50-word paragraph perfectly). It makes doomscrolling not worth the effort. 

## 2. Vision Statement

The attention economy is predatory. Users are sold $100/yr subscriptions (like Opal) just to reclaim their own focus. ScreenShield is the definitive, one-time-purchase app blocker that uses zero-server infrastructure to enforce discipline.

## 3. Core Concept

The user selects a list of "Distracting Apps" (Instagram, TikTok, Reddit).
They set a "Focus Block" (e.g., 9 PM to 7 AM).
When 9 PM hits, the OS natively blocks those apps.
If the user tries to open Instagram, they hit the ScreenShield wall.
To unlock it, they must tap "Bypass" and complete the assigned Friction Task:
- **Math:** Solve 5 multi-digit multiplication problems.
- **Typing:** Type out a long, boring quote about productivity without typos.
- **Wait:** Stare at a countdown timer for exactly 60 seconds without leaving the app.

## 4. Target Audience
- Students studying for exams who lack self-control.
- Professionals struggling with "revenge bedtime procrastination."
- Anyone who feels disgusted by their weekly screen time report.

## 5. Monetization Strategy

**Freemium (One-Time IAP)**
- **Free Tier:** 1 Scheduled Block (e.g., just Bedtime). 1 default Friction Task (Waiting 30s).
- **Premium Tier ($14.99 One-Time):** Unlimited schedules. Custom Friction Tasks (Math, Long Typing). "Strict Mode" (impossible to bypass the block even with a task until the time is up).
- **Why this maximizes revenue:** The $15 upfront price positions it as the "ethical alternative" to Opal's $100/yr subscription. Students are highly price-sensitive to subscriptions but will impulse-buy a $15 lifetime tool during finals week.

## 6. Platform Risks & Blockers

### GO/NO-GO: Apple FamilyControls Entitlement

Apple's FamilyControls framework (Screen Time API) is the only way to block other apps at the OS level on iOS. However, it requires a special entitlement (`com.apple.developer.family-controls`) that Apple **rarely grants to third-party developers**. This entitlement is primarily intended for parental-control apps built by established companies.

**Key facts:**
- Without this entitlement, the iOS app **cannot** block other apps at the OS level. The core feature of ScreenShield is non-functional on iOS without it.
- The entitlement must be explicitly requested via the Apple Developer account with a written justification explaining the use case.
- Apple reviews these requests manually and rejection is common. There is no guaranteed timeline.
- Apps that are approved may face additional App Store Review scrutiny.

**This is a GO/NO-GO blocker that must be resolved before development starts.** Do not invest engineering time until the entitlement request has been submitted and approved (or a fallback strategy is confirmed).

### Fallback Strategies (if entitlement is denied)

If Apple denies the FamilyControls entitlement, the following alternatives should be evaluated:

1. **Focus Mode integration via Shortcuts:** Leverage Apple's Shortcuts automation to trigger Focus Modes that silence specific app notifications. Does not truly block apps but reduces temptation.
2. **VPN-based blocking (like Freedom app):** Route traffic through a local on-device VPN that blocks network requests to specific app domains. Effective for social media but does not prevent offline app usage.
3. **Notification-based reminders without actual blocking:** When the user opens a blocked app during a Focus Block, ScreenShield sends a persistent notification reminding them to close it. Relies entirely on user willpower — weakest option.
4. **Accessibility-based overlay approach (Android only):** On Android, use Accessibility Services to detect when a blocked app is foregrounded and overlay a full-screen ScreenShield barrier. This approach is viable on Android but has **no iOS equivalent**.

## 7. Marketing & User Acquisition Strategy
**Classification:** Tier 3 Danger Zone (Expensive to market on social media)
**Primary Ad Platforms:** Apple Search Ads, Reddit (Productivity subreddits).
**Targeting:** Students during finals, "doomscrolling" searches.
**Core Hook:** "Apple Screen Time is a polite suggestion. ScreenShield is a wall. It forces you to do math to unlock Instagram."
**Geographic Strategy:** US/UK/Canada.

