-- SpaceX Launch Analytics — Portfolio Queries
-- Table: launches (loaded from spacex_clean_merged.csv into spacex.db)

-- 1. Success rate by rocket
SELECT
    rocket_name,
    COUNT(*)                                   AS total_launches,
    SUM(success)                                AS successful_launches,
    ROUND(100.0 * SUM(success) / COUNT(*), 1)   AS success_rate_pct
FROM launches
GROUP BY rocket_name
ORDER BY success_rate_pct DESC;


-- 2. Success rate by launchpad
SELECT
    launchpad_name,
    COUNT(*)                                   AS total_launches,
    SUM(success)                                AS successful_launches,
    ROUND(100.0 * SUM(success) / COUNT(*), 1)   AS success_rate_pct
FROM launches
GROUP BY launchpad_name
ORDER BY success_rate_pct DESC;


-- 3. Landing success rate by year (shows improvement over time)
-- Two rates are reported: as a share of ALL launches that year, and as a share of only the
-- launches where a landing was actually attempted (some missions never attempt one, e.g. heavy
-- GTO payloads that leave no fuel margin for recovery).
SELECT
    year,
    COUNT(*)                                            AS total_launches,
    SUM(landing_attempted)                              AS landing_attempts,
    SUM(landing_success)                                AS successful_landings,
    ROUND(100.0 * SUM(landing_success) / COUNT(*), 1)   AS landing_success_rate_pct_all_launches,
    ROUND(100.0 * SUM(landing_success) /
          NULLIF(SUM(landing_attempted), 0), 1)         AS landing_success_rate_pct_of_attempts
FROM launches
GROUP BY year
ORDER BY year;


-- 4. Does cores_reused correlate with landing_success?
SELECT
    CASE WHEN cores_reused > 0 THEN 'Reused core(s)' ELSE 'New core' END AS core_status,
    COUNT(*)                                          AS total_launches,
    SUM(landing_success)                               AS successful_landings,
    ROUND(100.0 * SUM(landing_success) / COUNT(*), 1)  AS landing_success_rate_pct
FROM launches
GROUP BY core_status;
-- Point-biserial correlation (computed in pandas, not plain SQL): r = 0.435 -- a moderate
-- positive relationship. Read with care: reuse became common in the same years landing
-- technology matured, so year is a confound, not proof reuse itself improves the odds.
