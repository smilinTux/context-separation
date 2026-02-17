#!/bin/bash
# MANDATORY Context Enforcement — MUST run before ANY message to group chats
# Usage: source this in agent workflows or call before message tool
# Will exit with error code 1 if message violates context rules

set -e

MESSAGE="$1"
CHANNEL="$2"

if [ -z "$MESSAGE" ] || [ -z "$CHANNEL" ]; then
    echo "❌ FAIL: Usage enforce-context.sh '<message>' '<channel_id>'"
    exit 1
fi

# Run validation
VALIDATION_OUTPUT=$("$(dirname "$0")/validate-message.sh" "$MESSAGE" "$CHANNEL" 2>&1)
EXIT_CODE=$?

if [ $EXIT_CODE -ne 0 ]; then
    echo ""
    echo "🚨🚨🚨 CONTEXT VIOLATION BLOCKED 🚨🚨🚨"
    echo ""
    echo "$VALIDATION_OUTPUT"
    echo ""
    echo "❌ MESSAGE NOT SENT — Context violation detected"
    echo "💡 Fix the message content or use the correct channel"
    exit 1
fi

echo "✅ Context validated — Message is safe to send"
exit 0
