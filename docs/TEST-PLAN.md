# ScreenShield Test Plan

**Document:** TEST-PLAN.md  

## 1. Strategy
The primary risk is **Circumvention**. Users *will* try to cheat the app. We must test every possible way to kill the blocker.

## 2. Testing Tiers
- **Integration Tests:** Bridge testing for the native FamilyControls/Accessibility APIs.
- **E2E Tests:** End-to-end schedule creation and verification that the OS picker successfully saves the opaque tokens.
- **Manual QA (Adversarial):**
  - Force-quit ScreenShield. Does the block hold?
  - Change the device system time. Does the block trigger/lift prematurely?
  - Try to copy-paste into the Friction Task. Does it block the paste action?