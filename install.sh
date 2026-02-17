#!/bin/bash
# Context Separation - Message Bodyguard Installer
# Because one wrong message can ruin your life

set -e

echo ""
echo "🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️"
echo ""
echo "   ██████╗ ██████╗ ███╗   ██╗████████╗███████╗██╗  ██╗████████╗"
echo "   ██╔══██╗██╔══██╗████╗  ██║╚══██╔══╝██╔════╝██║  ██║╚══██╔══╝"
echo "   ██║  ██║██████╔╝██╔██╗ ██║   ██║   █████╗  ███████║   ██║   "
echo "   ██║  ██║██╔══██╗██║╚██╗██║   ██║   ██╔══╝  ██╔══██║   ██║   "
echo "   ██████╔╝██║  ██║██║ ╚████║   ██║   ███████╗██║  ██║   ██║   "
echo "   ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═══╝   ╚═╝   ╚══════╝╚═╝  ╚═╝   ╚═╝   "
echo ""
echo "           🛡️  M E S S A G E   B O D Y G U A R D  🛡️"
echo ""
echo "🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️🛡️"
echo ""
echo "Welcome! This tool will prevent you from:"
echo "  💀 Sending 'I hate my boss' to your boss"
echo "  💀 Telling Client A about Client B's confidential info"
echo "  💀 Sharing divorce details in the family reunion chat"
echo "  💀 Leaking trade secrets because you're multitasking"
echo ""
echo "One wrong message can cost you your job, your relationships,"
echo "or your reputation. Let's fix that."
echo ""

# Check dependencies
if ! command -v jq &> /dev/null; then
    echo "❌ jq is required but not installed."
    echo "   Install with: sudo apt-get install jq  (Debian/Ubuntu)"
    echo "              or: brew install jq          (macOS)"
    exit 1
fi

echo "✅ Dependencies check passed!"
echo ""

# Create contexts.json if it doesn't exist
if [ ! -f "contexts.json" ]; then
    echo "📝 Creating your context configuration..."
    cat > contexts.json << 'EOF'
{
  "work": {
    "channels": [],
    "allowed_topics": ["projects", "meetings", "deliverables", "updates"],
    "forbidden_topics": ["gossip", "complaints", "job-search", "side-hustle", "personal"],
    "created": ""
  },
  "personal": {
    "channels": [],
    "allowed_topics": ["family", "friends", "life", "venting"],
    "forbidden_topics": ["work-secrets", "client-info", "trade-secrets"],
    "created": ""
  }
}
EOF
    echo "✅ contexts.json created!"
    echo ""
fi

# Make scripts executable
echo "🔧 Setting up scripts..."
chmod +x scripts/*.sh
echo "✅ Scripts ready!"
echo ""

echo "🎉 INSTALLATION COMPLETE!"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📋 NEXT STEPS:"
echo ""
echo "1️⃣  Define your contexts:"
echo "   ./scripts/setup-context.sh \"work\" \"telegram:-100123456\" \\"
echo "     \"projects,meetings\" \"gossip,complaints\""
echo ""
echo "2️⃣  Test the guard:"
echo "   ./scripts/validate-message.sh \\"
echo "     \"Your message here\" \\"
echo "     \"telegram:-100123456\""
echo ""
echo "3️⃣  NEVER send to group chats without validation!"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "🛡️  Remember: Trust is everything. One mistake kills it."
echo ""

# Interactive setup offer
echo "Want to set up your first context now? (y/n)"
read -r SETUP_NOW

if [[ $SETUP_NOW =~ ^[Yy]$ ]]; then
    echo ""
    echo "🎯 Let's set up your first context!"
    echo ""
    
    echo "What should we call this context? (e.g., 'work', 'side-hustle', 'family'):"
    read -r CONTEXT_NAME
    
    echo "What's the channel ID? (e.g., 'telegram:-100123456789'):"
    read -r CHANNEL_ID
    
    echo "What topics are ALLOWED in this context? (comma-separated):"
    read -r ALLOWED_TOPICS
    
    echo "What topics are FORBIDDEN? (comma-separated):"
    read -r FORBIDDEN_TOPICS
    
    ./scripts/setup-context.sh "$CONTEXT_NAME" "$CHANNEL_ID" "$ALLOWED_TOPICS" "$FORBIDDEN_TOPICS"
    
    echo ""
    echo "✅ Context '$CONTEXT_NAME' created!"
    echo ""
    echo "Test it:"
    echo "   ./scripts/validate-message.sh \"test message\" \"$CHANNEL_ID\""
fi

echo ""
echo "🛡️🛡️🛡️ Your messages are now protected! 🛡️🛡️🛡️"
echo ""
