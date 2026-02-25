# Mission Control - Command Center Module

## ✅ Complete

Your Mission Control dashboard now includes a full **🏢 Command Center** tab for managing your AI agents/team.

## Features Added

### 1. Agent Management Grid
- Cards displayed in responsive grid (4 per row on desktop, 1 on mobile)
- Each card shows:
  - Agent avatar (emoji)
  - Name and role/title
  - Status dot with color coding:
    - 🟢 **Online** (green with glow)
    - 🟠 **Busy** (yellow with glow)
    - ⚪ **Offline** (gray with glow)
  - Model being used (gpt-4o-mini, claude-sonnet, etc.)
  - Last active timestamp
- Cards are clickable to open detail panel

### 2. Agent Detail Panel (Slide-Out)
- Opens from right side when you click an agent card
- Shows full agent information:
  - **Description:** Full role and capabilities explanation
  - **Status & Model:** Current status, model in use, last activity
  - **Capabilities:** List of what the agent can do (with ✓ icons)
  - **Recent Activity Log:** Last 3-5 actions with timestamps
- **"Send Task" button** at bottom opens task modal
- Smooth slide-in/out animation

### 3. Send Task Modal
- Opens when you click "Send Task" from agent panel
- Fields:
  - Task description (textarea)
  - Priority (Low/Medium/High dropdown)
- Task gets saved to agent's activity log immediately
- Shows as "Just now" in activity feed
- Confirmation with addActivity log entry

### 4. Executive Decisions Section
- Below agent grid on Command Center tab
- **Add Decision button** opens modal to log decisions
- Each decision shows:
  - Date
  - Question/issue that was being decided
  - Decision summary (why/what was decided)
  - Agent tags showing which agents were consulted
  - Delete button
- Decisions stored in localStorage, persist across sessions
- Displays in reverse chronological order (newest first)

### 5. Decision Modal
- Form fields:
  - Question/Issue (text input)
  - Decision Summary (textarea)
  - Agent Checkboxes (auto-populated from agents list)
- Save logs the decision with today's date
- Agents consulted are tagged on the decision card

## Sample Data (Pre-Populated)

**4 Agents:**
1. **Merlin** (🧙) — Primary Assistant
   - Model: gpt-4o-mini
   - Status: Online
   - Capabilities: Task coordination, Research, Writing, Code review, Email, Obsidian vault

2. **Architect** (🏗️) — Infrastructure & Design
   - Model: claude-sonnet
   - Status: Online
   - Capabilities: Architecture design, System planning, Infrastructure, Performance, Security

3. **Code Scout** (⚙️) — Development & QA
   - Model: gpt-4o
   - Status: Busy
   - Capabilities: Implementation, Debugging, Testing, Performance, Integration

4. **Research Bot** (🔍) — Market Intelligence
   - Model: haiku
   - Status: Offline
   - Capabilities: Market research, Competitor analysis, Trends, Data collection, Reports

**2 Sample Decisions:**
- Prioritization: terrain.tv MVP over Way Forward integration fixes
- Tech stack selection for terrain.tv

**Activity Logs:**
- Each agent has recent activity timestamps showing what they've worked on

## Technical Details

### Data Storage
- All agent data, decisions, and activity logs stored in localStorage
- Persists across browser sessions
- Full state managed in `STATE.agents` and `STATE.decisions`

### Design
- Matches existing dark glassmorphism theme
- Color-coded status dots with glow effects
- Smooth animations (fadeInUp for cards, slideIn for panel)
- Responsive: grid adapts from 4 columns → 1 column on mobile
- Agent panel becomes full-width on mobile

### Interactivity
- Click agent card → slide-out detail panel
- Click "Send Task" → modal appears with agent name pre-filled
- Add task → activity log updates immediately, panel refreshes
- Add decision → saved with date and agent tags
- Delete decision → confirmation, then removed from log

## Usage Examples

**Sending a Task:**
1. Click an agent card (e.g., Merlin)
2. Side panel opens showing description, capabilities, recent activity
3. Click "Send Task" button
4. Modal appears: "Send Task to Merlin"
5. Type task description, select priority
6. Click "Send Task"
7. Activity log updates: "Assigned task: [description]..."

**Logging a Decision:**
1. On Command Center tab, scroll to "Executive Decisions"
2. Click "+ Add Decision"
3. Fill in:
   - Question: "Should we use Next.js or Remix?"
   - Summary: "Chose Next.js for better ecosystem and SSR support"
   - Check: "Architect" and "Code Scout"
4. Click "Log Decision"
5. Decision appears in log with date, question, summary, and agent tags

## Next Steps (Optional Enhancements)

- Connect to real OpenClaw agent status API
- Auto-update agent status based on actual session state
- Pull real activity logs from session history
- Show agent performance metrics (tasks completed, avg time, etc.)
- Agent workload distribution (show what each is currently working on)
- Integrate with heartbeat to auto-update agent status
- Export decision log as PDF/markdown
- Search decisions by agent or date range

---

**File:** `/Users/merlinclawbot/.openclaw/workspace/mission-control.html`

Try clicking on an agent card and sending a task. Then log an executive decision to see it in action!
