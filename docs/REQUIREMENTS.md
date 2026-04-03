# ScreenShield Requirements

**Document:** REQUIREMENTS.md  
**Product:** ScreenShield  
**Publisher:** Heldig Lab  

---

## 1. Functional Requirements

### 1.1 App Selection & Blocking (FR-001 to FR-010)
| ID | Requirement | Priority |
|---|---|---|
| FR-001 | The system shall prompt the user to authorize native OS Screen Time / Accessibility permissions. | Critical |
| FR-002 | The system shall present a native OS picker allowing the user to select specific apps or categories to block. | High |
| FR-003 | The system shall enforce the block at the OS level, preventing the selected apps from launching. | Critical |

### 1.2 Scheduling (FR-011 to FR-020)
| ID | Requirement | Priority |
|---|---|---|
| FR-011 | The system shall allow users to create recurring "Focus Blocks" (e.g., Mon-Fri, 09:00 - 17:00). | High |
| FR-012 | The system shall automatically engage the OS block when a schedule begins. | High |

### 1.3 Friction Tasks (FR-021 to FR-030)
| ID | Requirement | Priority |
|---|---|---|
| FR-021 | The system shall provide a "Bypass" option during an active block. | High |
| FR-022 | The system shall require the user to successfully complete a "Friction Task" before temporarily lifting the block (15 mins). | High |
| FR-023 | Friction Task: "Typing" - require typing a long, boring quote about productivity without typos. | High |
| FR-024 | Friction Task: "Math" - require solving 5 multi-digit multiplication problems. | High |
| FR-025 | Friction Task: "Wait" - require staring at a countdown timer for exactly 60 seconds without leaving the app. | High |

### 1.4 Free Tier (FR-031 to FR-035)
| ID | Requirement | Priority |
|---|---|---|
| FR-031 | The free tier shall allow exactly 1 scheduled Focus Block. | High |
| FR-032 | The free tier shall provide exactly 1 default Friction Task: a 30-second wait timer. | High |
| FR-033 | The free tier shall not allow the user to choose or change the Friction Task type. | Medium |

### 1.5 Premium Features — $14.99 One-Time IAP (FR-036 to FR-045)
| ID | Requirement | Priority |
|---|---|---|
| FR-036 | Premium shall unlock unlimited Focus Block schedules. | High |
| FR-037 | Premium shall unlock the choice of Friction Task type: Math (5 multi-digit multiplication problems), Typing (long boring quote without typos), or Wait (60-second countdown). | High |
| FR-038 | Premium shall unlock "Strict Mode" (disables the Bypass button entirely — the block cannot be lifted until the scheduled time expires). | High |
| FR-039 | Premium shall unlock custom Friction Task difficulty (e.g., number of math problems, quote length, wait duration). | Medium |
| FR-040 | The system shall use a $14.99 one-time non-consumable IAP via RevenueCat for Premium unlock. | High |

## 2. Non-Functional Requirements
- **Privacy:** No tracking of the apps selected by the user. Zero backend.
- **Resilience:** The app must be difficult to circumvent. If the user force-closes ScreenShield, the OS-level block must remain active.