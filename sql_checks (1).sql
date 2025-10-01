-- QA Ops SQL spot checks
-- Exposure count by date/segment
SELECT event_date, segment, COUNT(*) AS exposures
FROM event_exposures
WHERE event_key = 'welcome_bonus'
  AND event_date BETWEEN '2025-09-27' AND '2025-09-30'
GROUP BY 1,2 ORDER BY 1,2;

-- Claim conversion rate per segment (variant vs control)
SELECT segment,
       SUM(CASE WHEN event='claim' THEN 1 ELSE 0 END)::float / NULLIF(SUM(CASE WHEN event='exposure' THEN 1 ELSE 0 END),0) AS claim_rate
FROM event_stream
WHERE event_key = 'welcome_bonus'
GROUP BY 1;

-- Platform split sanity
SELECT platform, COUNT(*) AS exposures
FROM event_exposures
WHERE event_key = 'welcome_bonus'
GROUP BY 1;

-- Country targeting
SELECT country, COUNT(*) AS exposures
FROM event_exposures
WHERE event_key = 'welcome_bonus'
GROUP BY 1;

-- Crash-rate guardrail
SELECT 100.0 * SUM(CASE WHEN crash=1 THEN 1 ELSE 0 END) / COUNT(*) AS crash_rate_pct
FROM session_metrics
WHERE session_date BETWEEN '2025-09-27' AND '2025-09-30';
