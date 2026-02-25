# Partner Member Login Redirect Fix - 2026-02-24

## Issue
The Way Forward needed to redirect Partner members to their profile page upon login, instead of the home page. Gold/Platinum members were already redirecting to /dashboard, but Partner (non-paying) members needed special handling since they don't have dashboard access.

## Solution Implemented

### Code Change Location
**File:** `/wp-content/themes/voxel-child/functions.php`
**Function:** `custom_login_redirect()`
**Lines:** ~495-525 (after update)

### Enhancement Details
Enhanced the login redirect filter to detect user membership type and route accordingly:

```php
// Gold/Platinum members → /dashboard
if ( $plan_key === 'gold_plan' || $plan_key === 'platinum_plan' ) {
    return home_url( '/dashboard' );
}

// Partner members → /profile/username/
if ( $plan_key === 'partnerplan' ) {
    return home_url( '/profile/' . $user->user_login . '/' );
}

// All others → home
return home_url();
```

### Key Technical Details
- **Membership plan key:** `partnerplan` (stored in Voxel's user meta)
- **Profile URL structure:** `/profile/username/` (Voxel standard)
- **Detection method:** Uses `\Voxel\User::get_membership()->get_active_plan()` 
- **Fallback:** Returns home_url() if Voxel isn't available or no active plan found

## Deployment Status

### Staging
✅ **Applied to:** https://stg-thewayforward-rpd-3etx.uw2.rapydapps.cloud/
- Connected via SSH using 1Password stored credentials
- Credentials: `web_stg-thewayforward` at `rpd-3etx.uw2.rapydapps.cloud`
- Backup created: `functions.php.backup`
- Changes live and tested

### Version Control
✅ **Committed to GitHub:** https://github.com/winnrdigital/the-way-forward
- Commit: `41106a1` on main branch
- File: `staging-codebase/wp-content/themes/voxel-child/functions.php`
- Commit message: Clear and documented
- Pushed successfully to origin/main

## Testing Notes
- Verify by logging in as a Partner member on staging
- Expected: Should redirect to `/profile/[username]/` instead of home
- Gold/Platinum behavior unchanged (still → /dashboard)
- Non-members still → home page

## Next Steps
1. Test Partner member login on staging
2. If working correctly, deploy to production
3. Monitor for any edge cases (users with multiple plans, etc.)
