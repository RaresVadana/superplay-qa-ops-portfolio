# A/B Test One‑Pager — Welcome Bonus
Goal: Improve D1 conversion for new users without harming stability.

Hypothesis: Increasing welcome coins from 5,000 to 6,500 improves D1 conversion.

Primary metric: D1 conversion rate (exposed → claimed)
Guardrails: crash_rate <= 1.0%; purchase_decline_rate <= baseline + 2%

Design:
- Population: new_users in RO/PL/HU on iOS & Android
- Allocation: 50/50 control (5,000) vs variant (6,500)
- Window: 2025‑09‑27 09:00Z → 2025‑09‑30 21:59Z

Rollout:
1) Stage config → sanity
2) Enable in prod → verify exposure in 10 min
3) Monitor guardrails hourly; pause if breached
4) Analyze and document decision
