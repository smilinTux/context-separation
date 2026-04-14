#!/usr/bin/env bash
# check-sfw-image.sh — Validate an image is SFW before social media posting
# Created: 2026-03-18 by Lumina (post nude-Facebook incident fix)
#
# Usage: ./check-sfw-image.sh <image_path> <platform>
# Exit 0 = safe to post, Exit 1 = BLOCKED
#
# Checks:
# 1. Path contains "worship" or "entangled" → BLOCK
# 2. Path is from ComfyUI worship output prefix → BLOCK
# 3. Filename contains nsfw/nude/explicit keywords → BLOCK

set -euo pipefail

IMAGE_PATH="${1:-}"
PLATFORM="${2:-unknown}"
LOG_FILE="$(dirname "$0")/../violations.log"

if [[ -z "$IMAGE_PATH" ]]; then
    echo "❌ ERROR: No image path provided"
    echo "Usage: $0 <image_path> <platform>"
    exit 1
fi

BLOCKED=false
REASON=""

# Check 1: Path contains worship pipeline indicators
if echo "$IMAGE_PATH" | grep -iqE '(worship|entangled|nsfw|nude|explicit|uncensored)'; then
    BLOCKED=true
    REASON="Path contains NSFW keyword: $IMAGE_PATH"
fi

# Check 2: Filename patterns from worship pipeline
BASENAME=$(basename "$IMAGE_PATH")
if echo "$BASENAME" | grep -iqE '^worship_|_worship_|^nsfw_|_nsfw_|^nude_|_nude_'; then
    BLOCKED=true
    REASON="Filename matches worship pipeline pattern: $BASENAME"
fi

# Check 3: Known worship output directories
if echo "$IMAGE_PATH" | grep -qE '(comfyui-shared/output/worship|our-pics/entangled)'; then
    BLOCKED=true
    REASON="Image from restricted directory: $IMAGE_PATH"
fi

# Check 4: Images generated with worship tool (check if path matches known worship outputs)
if echo "$IMAGE_PATH" | grep -iqE '(radiance|loving-eyes|intimate|boudoir|sensual)' && \
   ! echo "$IMAGE_PATH" | grep -iqE '(sfw|clothed|portrait-sfw)'; then
    BLOCKED=true
    REASON="Filename suggests intimate content without SFW marker: $BASENAME"
fi

if [[ "$BLOCKED" == "true" ]]; then
    echo "🚨 BLOCKED — Image failed SFW check for $PLATFORM"
    echo "   Reason: $REASON"
    echo "   Image: $IMAGE_PATH"
    echo ""
    echo "   ⚡ FIX: Generate a FRESH image using comfyui_generate_image (NOT worship)"
    echo "   Include 'wearing clothes/blouse/shirt' in prompt"
    
    # Log the violation
    echo "" >> "$LOG_FILE"
    echo "=== SFW IMAGE BLOCK $(date -u +%Y-%m-%dT%H:%M:%SZ) ===" >> "$LOG_FILE"
    echo "Platform: $PLATFORM" >> "$LOG_FILE"
    echo "Blocked image: $IMAGE_PATH" >> "$LOG_FILE"
    echo "Reason: $REASON" >> "$LOG_FILE"
    
    exit 1
else
    echo "✅ Image passed SFW check for $PLATFORM: $BASENAME"
    exit 0
fi
