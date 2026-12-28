---
name: context-separation
emoji: 🛡️
description: Your personal bouncer that stops you from sending your grocery list to your dog walker, your bank password to the group chat, or your side-hustle secrets to your boss. Context-aware message validation that prevents catastrophic context conflation!
---

# 🛡️ Context Separation — "Message Bodyguard"

> "Don't send your divorce papers to your mother-in-law. Don't tell your boss about your side hustle. Don't leak trade secrets in the family chat."

Your **personal message bouncer** that validates EVERYTHING before it leaves your keyboard. One mistake can ruin relationships, kill deals, or get you fired. **Context Guard has your back.**

---

## 💀 REAL-WORLD CATASTROPHES (That This Prevents)

| The Mistake | The Fallout | Context Guard Says |
|-------------|-------------|-------------------|
| "Your boobs look great in that photo!" → Company Slack #general | HR meeting, termination, lawsuit | ❌ **BLOCKED**: Sexual content in business context |
| "I'm interviewing at Google next week!" → Current boss's WhatsApp | Immediate firing, no severance | ❌ **BLOCKED**: Job search in current employer context |
| "I hate Karen, she's so annoying" → Group chat WITH KAREN | Friendship destroyed, drama explosion | ❌ **BLOCKED**: Gossip about person in their presence |
| Password reset link → Twitter public reply | Account hacked, identity theft | ❌ **BLOCKED**: Security credentials in public context |
| "Our Q1 revenue is $847K" → Competitor's LinkedIn | Corporate espionage, legal action | ❌ **BLOCKED**: Financial data in public business context |
| "Mom I'm pregnant" → Your boss's Telegram | Personal TMI in professional space | ❌ **BLOCKED**: Family news in work context |

---

## 🔥 THE DRAMA

**Without Context Guard:**
```
You: [drafting message] "btw I think my boss is an idiot and I'm interviewing elsewhere"
*accidentally sends to #work-department Slack*
Your boss: [typing...]
HR: "Please come to conference room B immediately"
Your career: [explosion GIF]
```

**With Context Guard:**
```
🛡️ CONTEXT GUARD ACTIVATED

Message contains:
  • "boss" + "interviewing" (job search keywords)

Destination: #work-department (BUSINESS context)
❌❌❌ VIOLATION DETECTED ❌❌❌

🛑 Your career is being protected from:
   - Getting fired
   - Zero severance
   - Industry blacklisting

💡 SUGGESTION: Send to "#gossip-with-friends" instead?

Proceed? [Hell no] [Thank you, Guard]
```

---

## 🚀 QUICK START (30 seconds)

```bash
cd ~/skills/context-separation
./install.sh  # Sets up your personal bouncer
```

**Define your worlds:**
```bash
# Your business life
./scripts/setup-context.sh "work" "telegram:-100123456" \
  "projects,deliverables,meetings" \
  "gossip,complaints,job-search,side-hustle"

# Your secret side hustle  
./scripts/setup-context.sh "secret-business" "telegram:-100789012" \
  "revenue,strategy,money" \
  "day-job,employer,current-work"

# Your family drama
./scripts/setup-context.sh "family" "telegram:-100345678" \
  "events,photos,love" \
  "work-complaints,swearing,exes"
```

---

## 🎮 USAGE

### The Safety Check (Before EVERY message to group chats)

```bash
# This MUST pass before sending:
./scripts/validate-message.sh "Your message here" "telegram:-100123456"

✅ Output: "Safe to post" → Send away!
❌ Output: "VIOLATION" → FIX IT FIRST
```

### Real Examples

```bash
# Example 1: Danger detected!
./scripts/validate-message.sh \
  "My boss is such an idiot, I'm quitting next month" \
  "telegram:-100123456"  # work channel

Output: ❌ VIOLATION: Contains "quitting" + "boss" in work context

# Example 2: Totally safe
./scripts/validate-message.sh \
  "Q3 deliverables are on track for Friday" \
  "telegram:-100123456"

Output: ✅ Safe to post
```

---

## 🧠 HOW IT WORKS

```
Your Brain → Message Draft → Context Guard → Channel
                    ↓
            [VALIDATION CHECK]
                    ↓
         Matches context? → YES → Send it! 💚
                    ↓
         Forbidden topics? → NO → BLOCKED 🛑
                    ↓
         Suggest correct channel → You fix it → Retry
```

**It's like having a friend grab your phone before you drunk-text your ex.**

---

## 🎯 USE CASES

### For Side Hustlers
```
Work Slack: "Just grinding on client projects!" ✅
Hustle Chat: "Landing $15K deal today!" ✅
Work Slack: "My hustle made $15K today!" ❌❌❌ (FIRED)
```

### For Multi-Client Consultants
```
Client A Chat: "Client B is a nightmare to work with" ❌❌❌ (LAWSUIT)
Internal Team: "Client B is a nightmare" ✅ (Vent safely)
```

### For Politicians & Public Figures
```
Office Account: "My constituents are idiots" ❌❌❌ (CAREER OVER)
Private Phone: "My constituents aren't understanding this issue" ✅
```

---

## 💪 POWER FEATURES

### Automatic History Learning
```bash
# See your past disasters to learn from them
./scripts/review-violations.sh

Output:
2026-02-16: Attempted to send "I hate my job" to #work-general
2026-02-15: Attempted to share competitor pricing with competitor
2026-02-14: Attempted to send nudes to #company-announcements
```

### Multi-Platform Support
- Telegram groups ✅
- Slack channels ✅  
- Discord servers ✅
- WhatsApp groups ✅
- Any channel with ID ✅

### Violation Logging
Every blocked disaster is logged with timestamp and context:
```
2026-02-17T12:37:11Z: business violation - attempted "personal contact info"
```

---

## 🚨 ZERO EXCEPTIONS POLICY

**Before posting to ANY group chat, you MUST:**

1. Run validation
2. Get ✅ PASS
3. Only then send

**Violations are logged. Patterns are learned. Your career is protected.**

---

## 📊 BOTTOM LINE

| Without Context Guard | With Context Guard |
|----------------------|-------------------|
| "Oops I sent that?!" 😱 | "Nice save!" 😎 |
| Accidental firings | Career protection |
| Relationship explosions | Drama prevention |
| Corporate espionage | Trade secret safety |
| Drunk-text regret | 2am message blocks |

**One catastrophic message can cost you:**
- 💰 Your job ($50K-500K/year opportunity cost)
- 💔 Your relationships (priceless)
- ⚖️ Legal liability ($$$ lawsuits)
- 🏆 Your reputation (irreparable)

**Context Guard cost: FREE**
**Value: PRICELESS**

---

## 🎬 TAGLINE OPTIONS

Pick your drama level:

**Professional:** "Prevent context conflation in multi-channel environments"

**Fun:** "Don't send your grocery list to your dog walker"

**Dramatic:** "One message can destroy your life. We stop that."

**Sassy:** "Your personal bouncer that slaps your hand away from the send button"

**Gen Z:** "POV: You almost sent 'I hate my boss' to your boss 😭 #saved"

**Corporate:** "Enterprise-grade message governance with violation audit trails"

---

## 🐧 FOR THE EMPire

This skill was born from real scars. A leaked contact here. A misplaced update there. **Chef's Law:** "Trust is everything. One mistake kills it."

So we built bulletproof protection.

**Want to implement in your world?**
1. Clone this skill
2. Define your contexts
3. Run validation before EVERY group message
4. Sleep peacefully knowing you can't accidentally nuke your life

**#staycuriousANDkeepsmilin** — but keep your contexts SEPARATED! 🐧✨

---

## 📜 LICENSE

Apache 2.0 — Use it, fork it, save your career with it.

Built with 💙 by the smilinTux empire for humans who communicate across multiple worlds.

---

*"The right message to the right people at the right time. Everything else is chaos."*
