# ScreenShield Detailed Test Cases

**Document:** TEST-CASES.md  

## 1. Blocking Logic (TC-100)
### TC-101: Active Schedule Block
1. Create a schedule for the current time. Select "Instagram".
2. Go to OS Home Screen. Tap Instagram.
3. **Expected:** ScreenShield instantly overlays its "Wall" screen. Instagram is inaccessible.

### TC-102: System Time Tampering
1. Create a schedule from 20:00 to 08:00.
2. At 21:00, change the OS system clock manually to 09:00.
3. Try to open a blocked app.
4. **Expected:** The block should ideally still hold (if relying on uptime instead of wall clock) or immediately log a "Tamper Attempt" locally.

## 2. Friction Tasks (TC-200)
### TC-201: Copy-Paste Denial
1. Trigger a block and select "Bypass".
2. Choose "Typing Task".
3. Copy a word from another app and try to paste it into the input field.
4. **Expected:** The paste action is ignored or clears the input box entirely.

### TC-202: Strict Mode
1. Enable "Strict Mode" (Premium).
2. Trigger an active block.
3. **Expected:** The "Bypass" button on the Wall screen is completely hidden. There is no way out until the timer expires.

## 3. Schedule Management (TC-100 continued)
### TC-103: Create Focus Block Schedule
1. Open the app. Navigate to "Create Schedule".
2. Set schedule name to "Bedtime". Set start time to 9:00 PM, end time to 7:00 AM.
3. Select "Instagram" and "TikTok" from the app picker.
4. Tap "Save".
5. **Expected:** The schedule "Bedtime" appears in the schedules list with the correct time range (9:00 PM - 7:00 AM) and both apps listed.

### TC-104: Schedule Activates and Blocks App
1. Create a schedule for the current time (or have "Bedtime" schedule active at 9:00 PM).
2. Go to the OS Home Screen. Tap Instagram.
3. **Expected:** ScreenShield's Wall screen appears immediately, preventing access to Instagram. TikTok is also blocked.

### TC-105: Math Friction Task — Correct Completion
1. Trigger a block. Tap "Bypass". Select "Math" friction task (Premium).
2. Solve all 5 multi-digit multiplication problems correctly.
3. **Expected:** After the 5th correct answer, a "Temporarily Unlocked" confirmation appears. The blocked app is accessible for exactly 15 minutes.

### TC-106: Typing Friction Task — Correct Completion
1. Trigger a block. Tap "Bypass". Select "Typing" friction task (Premium).
2. Type the entire displayed quote without any typos.
3. **Expected:** After submitting the correctly typed quote, a "Temporarily Unlocked" confirmation appears. The blocked app is accessible for exactly 15 minutes.

### TC-107: Wait Friction Task — Successful Completion
1. Trigger a block. Tap "Bypass". Select "Wait" friction task.
2. Stay on the countdown screen for the full 60 seconds without switching apps or leaving the screen.
3. **Expected:** After the 60-second countdown reaches 0, a "Temporarily Unlocked" confirmation appears. The blocked app is accessible for 15 minutes.

### TC-108: Typing Friction Task — Copy-Paste Denied
1. Trigger a block. Tap "Bypass". Select "Typing" friction task (Premium).
2. Copy a word from another app (e.g., Notes). Return to the Typing task input field and attempt to paste.
3. **Expected:** The paste action is ignored or the input field clears entirely. The user must type the quote manually.

### TC-109: Strict Mode — No Bypass Button
1. Enable "Strict Mode" in Premium settings.
2. Trigger an active block during a scheduled Focus Block.
3. **Expected:** The Wall screen shows the block message and remaining time. The "Bypass" button is completely absent — no tap target, no hidden gesture. The user must wait for the schedule to end.

### TC-110: Premium Gate — Second Schedule on Free Tier
1. As a free-tier user, create and save one Focus Block schedule successfully.
2. Tap "Create Schedule" to add a second schedule.
3. **Expected:** The Premium paywall modal appears immediately, explaining that unlimited schedules require Premium ($14.99). The second schedule is not created.

### TC-111: Premium Gate — Math/Typing Friction on Free Tier
1. As a free-tier user, trigger a block. Tap "Bypass".
2. Attempt to select "Math" or "Typing" friction task from the task picker.
3. **Expected:** The Premium paywall modal appears. The free tier only provides the "Wait 30s" friction task. Math and Typing options are visually locked or grayed out.

### TC-112: System Time Tampering — Forward Skip
1. Create a schedule from 9:00 PM to 7:00 AM. Wait for the block to activate at 9:00 PM.
2. Open iOS Settings > General > Date & Time. Manually change the system clock forward to 8:00 AM (past schedule end).
3. Attempt to open a blocked app.
4. **Expected:** The block persists. The app uses elapsed uptime or server-verified time, not wall clock. A "Tamper Attempt" event is logged locally.

### TC-113: Force Quit During Active Block
1. Have an active Focus Block with Instagram blocked.
2. Force-quit ScreenShield from the iOS app switcher.
3. Attempt to open Instagram.
4. **Expected:** The OS-level block remains active (Screen Time / Managed Settings). Instagram is still inaccessible. When ScreenShield is reopened, the block state is intact.

### TC-114: Temporary Unlock Expiration
1. Complete a friction task to receive a 15-minute temporary unlock.
2. Use the unblocked app. Wait for 15 minutes to elapse.
3. Attempt to continue using the app after 15 minutes.
4. **Expected:** The block re-engages automatically. The Wall screen appears again. The user must complete another friction task to regain temporary access.

### TC-115: Edit Existing Schedule
1. Open an existing schedule "Bedtime" (9:00 PM - 7:00 AM).
2. Tap "Edit". Change the end time from 7:00 AM to 6:00 AM. Tap "Save".
3. **Expected:** The schedule updates to show 9:00 PM - 6:00 AM. The next morning, the block lifts at 6:00 AM instead of 7:00 AM.

### TC-116: Delete Schedule
1. Open an existing schedule "Bedtime".
2. Tap "Delete Schedule". Confirm the deletion prompt.
3. **Expected:** The schedule is removed from the list. The previously blocked apps (Instagram, TikTok) are immediately unblocked. No residual OS-level restrictions remain for those apps from this schedule.

### TC-117: Restore Purchases on New Device
1. Install ScreenShield on a new device using the same Apple ID that purchased Premium.
2. Open the app. Navigate to Settings > "Restore Purchases".
3. **Expected:** The app validates the purchase via RevenueCat. All Premium features (unlimited schedules, Math/Typing friction tasks, Strict Mode, custom difficulty) become accessible.