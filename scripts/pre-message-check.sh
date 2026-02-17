#!/bin/bash
# Pre-Message Safety Check — Run before ANY message tool call
# Adds a "pause and verify" moment for group chats

CHANNEL="$1"

# Check if this is a group channel
if [[ "$CHANNEL" == *"-100"* ]]; then
    echo "⚠️  GROUP CHAT DETECTED: $CHANNEL"
    echo ""
    echo "🛑 STOP — Before sending, ask yourself:"
    echo "   1. Does this message ONLY contain topics for this context?"
    echo "   2. Am I mixing personal/empire with business?"
    echo "   3. Is this channel the RIGHT place for this content?"
    echo ""
    echo "📋 Channel Context Map:"
    echo "   -1003785842091 → SKGentis (business: revenue, trading, bots)"
    echo "   -1003899092893 → Operationors AI (sovereign AI, legal docs)"
    echo "   1594678363 → Personal (infrastructure, soul-blueprints, general)"
    echo ""
    echo "If YES to all → Proceed safely"
    echo "If NO to any → STOP and use correct channel"
    echo ""
    exit 1  # Forces caller to acknowledge
fi

exit 0
