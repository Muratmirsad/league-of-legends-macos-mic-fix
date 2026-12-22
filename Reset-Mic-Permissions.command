#!/bin/bash
# Resets macOS Microphone permissions (TCC) for League of Legends, Riot Client, and Terminal.
# Use this if macOS never shows the microphone permission prompt or permissions are stuck.

set -u

echo "=================================================="
echo "  Reset macOS Microphone Permissions (LoL)"
echo "=================================================="
echo ""

BUNDLES=(
    "com.riotgames.leagueoflegends"
    "com.riotgames.LeagueofLegends.LeagueClient"
    "com.riotgames.RiotGames.RiotClient"
    "com.apple.Terminal"
)

for bundle in "${BUNDLES[@]}"; do
    echo "Resetting Microphone permission for: $bundle"
    tccutil reset Microphone "$bundle" 2>/dev/null || true
done

echo ""
echo "Done! Next steps:"
echo "  1. Double-click 'Launch-LoL-With-Mic.command' to start League of Legends."
echo "  2. Join a party lobby and open Settings -> Voice."
echo "  3. Click 'Allow' when macOS asks for Microphone access."
echo ""
read -r -p "Press Enter to close this window..."
