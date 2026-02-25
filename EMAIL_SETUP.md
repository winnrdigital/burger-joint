# Email Setup — Read-Only Mode

## Status: ✅ COMPLETE

Your email access is now configured with **read-only restrictions**. You can read and compose drafts, but cannot send emails.

## Tools Installed

### gogcli (Primary)
- **CLI:** `/opt/homebrew/bin/gog`
- **Version:** v0.11.0
- **Auth:** OAuth2 with read-only scopes
- **Account:** merlinclawbot@gmail.com

### gog-safe (Safety Wrapper)
- **CLI:** `/Users/merlinclawbot/.openclaw/bin/gog-safe`
- **Purpose:** Blocks sending, allows read/draft operations
- **Recommended:** Use this instead of `gog` directly

### 1Password CLI (Supporting)
- **Auth:** Configured and working
- **Vaults:** Employee, Shared
- **Usage:** Retrieve stored secrets

## What You Can Do

### ✅ Allowed Operations

**Search and list emails:**
```bash
gog-safe gmail search 'is:unread'
gog-safe gmail search 'from:john@example.com'
gog-safe gmail search 'subject:important'
```

**Read email content:**
```bash
gog-safe gmail get 19c8c3e9a2df7d2b
gog-safe gmail attachment 19c8c3e9a2df7d2b [attachmentId]
```

**Create drafts (for review before sending):**
```bash
gog-safe gmail drafts create
```

**View Gmail web URLs:**
```bash
gog-safe gmail url [threadId]
```

### ❌ Blocked Operations

**Sending emails:**
```bash
gog-safe gmail send  ← BLOCKED
```

**Other write operations:**
- Delete emails
- Archive emails
- Add/remove labels
- Modify settings
- Track opens

## Security Model

### OAuth Scopes (Read-Only)
- `gmail.readonly` — Read emails only
- `calendar.readonly` — Read calendar events
- `drive.readonly` — Read Google Drive files
- `contacts.readonly` — Read contacts
- `tasks.readonly` — Read tasks
- No write or send permissions

### Safety Wrapper
- Blocks `gmail send` command
- Blocks `gmail track` command
- Allows all read operations
- Allows draft creation (drafts don't send automatically)

### Credentials Storage
- **OAuth tokens:** macOS Keychain (secure)
- **1Password secrets:** 1Password Vault (encrypted)
- **No passwords in config files** ✅

## Usage Examples

### List unread emails
```bash
gog-safe gmail search 'is:unread' --max 10
```

### Read an email
```bash
gog-safe gmail get 19c8c3e9a2df7d2b
```

### Search by sender
```bash
gog-safe gmail search 'from:Mike@example.com'
```

### Search recent emails
```bash
gog-safe gmail search 'newer_than:7d' --max 20
```

### Get Gmail web URL for an email
```bash
gog-safe gmail url 19c8c3e9a2df7d2b
```

## To Send an Email

If you need to send an email, you must:
1. **Create a draft:** Use `gog-safe gmail drafts create`
2. **Review the draft** in Gmail web interface
3. **Contact the administrator** to unlock send permissions

## Accessing Direct Commands

If you need to use gogcli without restrictions (requires admin override):
```bash
gog gmail [command]  # Direct gogcli (no safety wrapper)
```

But **gog-safe** is the recommended alias for safety.

## Key Files

- **Safety wrapper:** `/Users/merlinclawbot/.openclaw/bin/gog-safe`
- **OAuth credentials:** `~/Library/Application Support/gogcli/`
- **Google project:** "MerlinClaw Email" (Google Cloud Console)
- **1Password vault:** Shared vault (contains Gmail credentials reference)

## Future Enhancements

1. **Integrate gogcli skill into OpenClaw** — use natural language: "Show me unread emails"
2. **Email notification system** — periodic digest of important emails
3. **Draft review workflow** — compose → review → approval before send
4. **Archive old emails** — auto-organize read emails (when write access granted)

## Support

To modify permissions, send emails, or troubleshoot:
- Contact: Mike (administrator)
- Current restrictions are intentional for safety
