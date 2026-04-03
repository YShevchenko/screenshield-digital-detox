#!/bin/bash
# Script to generate Digital Detox (ScreenShield) UI designs using Google Stitch

set -e
WORK_DIR="/Users/yts/lab/planned/digital-detox/docs/stitch-designs"
mkdir -p "$WORK_DIR"
LOG_FILE="$WORK_DIR/generation.log"

echo "Starting Stitch Generation for Digital Detox (ScreenShield)..." > "$LOG_FILE"
TOKEN=$(gcloud auth application-default print-access-token)
export STITCH_ACCESS_TOKEN=$TOKEN
export GOOGLE_CLOUD_PROJECT=lab-apps-490222
export PATH="/opt/homebrew/bin:$PATH"

echo "Creating project..." | tee -a "$LOG_FILE"
PROJECT_JSON=$(stitch-mcp tool create_project -d '{"title": "ScreenShield - Vibecodable"}' -o json)
PROJECT_ID=$(echo "$PROJECT_JSON" | grep -o '"name":"projects/[^"]*' | cut -d'/' -f2 | head -1)

if [ -z "$PROJECT_ID" ]; then
  echo "Failed to create project." | tee -a "$LOG_FILE"
  exit 1
fi

declare -a PROMPTS=(
  "Mobile app home screen for an app blocker. Dark grey theme. A list showing scheduled blocks like 'Bedtime Focus 9PM-7AM'. A prominent orange button at the bottom saying 'Block Apps Now'."
  "Mobile app schedule editor. Dark theme. Large time pickers for Start and End. A row of day-of-the-week circles (M, T, W, Th, F, S, S). A button reading 'Select Apps to Block'."
  "Mobile app full-screen takeover block screen. Solid dark grey background. In the center, a large app icon (e.g., Instagram) with a red strikethrough. Bold white text below it: 'It is time to focus.' At the very bottom, small, dim grey text saying 'Bypass'."
  "Mobile app friction task screen. Dark theme. A large box displaying a 50-word text passage about productivity. Below it, an empty text input area where the user must type the passage exactly to unlock the app. A disabled 'Unlock' button."
  "Mobile app settings screen. Dark theme. A toggle switch for 'Strict Mode (Disable Bypass)'. A large section highlighting a $14.99 Premium Unlock for unlimited schedules."
)

declare -a FILENAMES=(
  "01_Dashboard"
  "02_ScheduleEditor"
  "03_BlockScreen"
  "04_FrictionTask"
  "05_Settings"
)

for i in "${!PROMPTS[@]}"; do
  export STITCH_ACCESS_TOKEN=$(gcloud auth application-default print-access-token)
  PROMPT="${PROMPTS[$i]}"
  FILENAME="${FILENAMES[$i]}"
  
  echo "Generating Screen $((i+1))/5: $FILENAME..." | tee -a "$LOG_FILE"
  SCREEN_JSON=$(stitch-mcp tool generate_screen_from_text -d "{\"projectId\": \"$PROJECT_ID\", \"prompt\": \"$PROMPT\"}" -o json || true)
  SCREEN_ID=$(echo "$SCREEN_JSON" | grep -o '"name":"projects/[^"]*/screens/[^"]*' | cut -d'/' -f4 | head -1)
  
  if [ -n "$SCREEN_ID" ]; then
    echo "  Success! Screen ID: $SCREEN_ID" | tee -a "$LOG_FILE"
    CODE_JSON=$(stitch-mcp tool get_screen_code -d "{\"projectId\": \"$PROJECT_ID\", \"screenId\": \"$SCREEN_ID\"}" -o json || true)
    echo "$CODE_JSON" > "$WORK_DIR/$FILENAME.json"
    echo "  Saved to $FILENAME.json" | tee -a "$LOG_FILE"
  else
    echo "  Failed to generate screen. Response: $SCREEN_JSON" | tee -a "$LOG_FILE"
  fi
done
echo "All tasks completed!" | tee -a "$LOG_FILE"