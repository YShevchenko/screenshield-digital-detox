# ScreenShield UI/UX Specification

**Document:** UI-UX-SPEC.md  
**Product:** ScreenShield  

## 1. Design Philosophy
- **Utilitarian & Stern:** The app shouldn't be "fun". It should feel like a security tool.
- **High Friction:** When a user hits a block, the UI should intentionally feel tedious to bypass.

## 2. Color Palette
- **Background:** `#1E1E1E` (Dark Grey).
- **Primary (Shield):** `#F39C12` (Warning Orange).
- **Danger (Block):** `#E74C3C` (Red).

## 3. Screens (Vibecodable)
1. **The Dashboard:** A list of active/upcoming schedules. A big button to "Block Apps Now".
2. **Schedule Editor:** Time picker (Start/End), day toggles (M-T-W-Th-F), and a button to "Select Apps to Block" (opens OS native picker).
3. **The Wall (The Block Screen):** A full-screen takeover. A huge icon of the app they tried to open with a strikethrough. Text: "It's time to focus." A small, faded "Bypass" button at the very bottom.
4. **Friction Task (Typing):** A large text box. The user must type exactly the paragraph shown above it. No copy-paste allowed.
5. **Settings:** Toggles for Strict Mode. Premium Unlock button ($14.99).