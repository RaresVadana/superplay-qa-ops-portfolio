# Bug Report — Incorrect Bonus on iOS (Welcome Bonus)
Environment: iOS 17.5, build 1.2.3 (Prod), segment: new_users_variant, country: RO

Steps to Reproduce:
1) Fresh install, sign up (RO)
2) Launch app, modal “Welcome Bonus v2” appears
3) Tap “Claim”

Expected: Balance +6,500; success toast; exposure + claim logged
Actual: Balance +5,000; toast OK; exposure OK; claim logged as 6,500

Artifacts: screenshot, device logs, config path (/configs/feature_flag.json)
Suspected cause: iOS fallback hard-coded; Android reads server config

Severity: High | Owner: Client/iOS | Jira: GAME‑231

Verification After Fix:
- Repeat scenario; confirm +6,500 on balance and analytics
- Regress Android path
- Confirm no drift in claim_rate or errors
