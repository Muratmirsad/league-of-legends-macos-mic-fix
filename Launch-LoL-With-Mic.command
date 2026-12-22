#!/bin/bash
# League of Legends macOS Microphone Fix
# Launches LeagueClient through Terminal so macOS properly triggers and grants Microphone permissions.

set -u

echo "=================================================="
echo "  League of Legends - macOS Microphone Fix"
echo "=================================================="
echo ""

# Locate League of Legends.app
LOL_APP=""
if [ -d "/Applications/League of Legends.app" ]; then
    LOL_APP="/Applications/League of Legends.app"
elif [ -d "$HOME/Applications/League of Legends.app" ]; then
    LOL_APP="$HOME/Applications/League of Legends.app"
else
    FOUND_APP="$(mdfind "kMDItemCFBundleIdentifier == 'com.riotgames.leagueoflegends'" 2>/dev/null | head -n 1)"
    if [ -n "$FOUND_APP" ] && [ -d "$FOUND_APP" ]; then
        LOL_APP="$FOUND_APP"
    fi
fi

if [ -z "$LOL_APP" ]; then
    echo "Error: Could not find 'League of Legends.app' on this Mac."
    echo "Please make sure League of Legends is installed in /Applications."
    echo ""
    read -r -p "Press Enter to close this window..."
    exit 1
fi

LOL_DIR="$LOL_APP/Contents/LoL"
LEAGUE_BIN="$LOL_DIR/LeagueClient.app/Contents/MacOS/LeagueClient"

if [ ! -x "$LEAGUE_BIN" ]; then
    echo "Error: LeagueClient executable was not found at:"
    echo "  $LEAGUE_BIN"
    echo ""
    read -r -p "Press Enter to close this window..."
    exit 1
fi

# Close any running Riot / League processes so the new Terminal-attached process inherits mic access
if pgrep -x "LeagueClient" >/dev/null 2>&1 || \
   pgrep -x "LeagueClientUx" >/dev/null 2>&1 || \
   pgrep -x "RiotClientServices" >/dev/null 2>&1 || \
   pgrep -x "Riot Client" >/dev/null 2>&1; then
    echo "Closing existing League of Legends / Riot Client processes..."
    killall "LeagueClient" "LeagueClientUx" "RiotClientServices" "Riot Client" 2>/dev/null || true
    sleep 2
fi

echo "Launching League of Legends with macOS microphone support..."
echo "Tip: Keep this Terminal window open while playing (you can minimize it)."
echo ""

cd "$LOL_DIR" || exit 1
"$LEAGUE_BIN"
EXIT_CODE=$?

if [ "$EXIT_CODE" -ne 0 ]; then
    echo ""
    echo "LeagueClient exited with code $EXIT_CODE."
    read -r -p "Press Enter to close this window..."
fi
