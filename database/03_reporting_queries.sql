
/*
=============================================================
PROJECT  : Gig Workforce and Freelance Talent Marketplace
SPRINT   : Sprint 1
FILE     : 03_reporting_queries.sql
DATABASE : Gig_Workforce_DB
SQL      : SQL Server 2025

DELIVERABLE: S1-O4 - Advanced SQL Reporting

REPORTS:
R1 - Top Freelancers by Earnings and Rating
R2 - Job Fill Rate
R3 - Skill Demand Compared with Skill Supply

VIEW:
vw_FreelancerPerformance

=============================================================
*/

USE Gig_Workforce_DB;
GO

SET NOCOUNT ON;
GO


-- =========================================================
-- 1. FREELANCER PERFORMANCE VIEW
-- =========================================================
-- Calculates:
-- Total paid amount
-- Total platform commission
-- Freelancer net earnings
-- Average customer rating
-- Total reviews
--
-- Net Earnings = Paid Amount - Commission Amount
--
-- Only completed and paid contracts contribute to earnings.
-- Separate aggregations prevent duplicate totals.

CREATE OR ALTER VIEW dbo.vw_FreelancerPerformance
AS

SELECT
    f.freelancer_id,
    f.full_name,
    f.email,
    f.experience_years,
    f.hourly_rate,

    ISNULL(e.total_paid_amount, 0) AS total_paid_amount,

    ISNULL(e.total_commission, 0) AS total_commission,

    ISNULL(e.net_earnings, 0) AS net_earnings,

    ISNULL(r.average_rating, 0) AS average_rating,

    ISNULL(r.total_reviews, 0) AS total_reviews

FROM dbo.Freelancer f

LEFT JOIN
(
    SELECT
        p.freelancer_id,

        SUM(c.paid_amount) AS total_paid_amount,

        SUM(c.commission_amount) AS total_commission,

        SUM(c.paid_amount - c.commission_amount) AS net_earnings

    FROM dbo.Proposal p

    INNER JOIN dbo.Contract c
        ON p.proposal_id = c.proposal_id

    WHERE
        c.status = 'Completed'
        AND c.payment_status = 'Paid'

    GROUP BY
        p.freelancer_id

) e
    ON f.freelancer_id = e.freelancer_id

LEFT JOIN
(
    SELECT
        p.freelancer_id,

        CAST
        (
            AVG(CAST(r.rating AS DECIMAL(5,2)))
            AS DECIMAL(5,2)
        ) AS average_rating,

        COUNT(r.review_id) AS total_reviews

    FROM dbo.Proposal p

    INNER JOIN dbo.Contract c
        ON p.proposal_id = c.proposal_id

    INNER JOIN dbo.Review r
        ON c.contract_id = r.contract_id

    GROUP BY
        p.freelancer_id

) r
    ON f.freelancer_id = r.freelancer_id;
GO


-- =========================================================
-- R1: TOP FREELANCERS BY EARNINGS AND RATING
-- =========================================================
-- Ranking:
-- 1. Highest net earnings
-- 2. Highest average rating
--
-- All freelancers are displayed, including those without
-- completed paid contracts or customer reviews.

PRINT 'R1 - TOP FREELANCERS BY EARNINGS AND RATING';

SELECT
    freelancer_id,
    full_name,
    experience_years,

    total_paid_amount,
    total_commission,
    net_earnings,

    average_rating,
    total_reviews,

    DENSE_RANK() OVER
    (
        ORDER BY
            net_earnings DESC,
            average_rating DESC
    ) AS freelancer_rank

FROM dbo.vw_FreelancerPerformance

ORDER BY
    freelancer_rank,
    full_name;
GO


-- =========================================================
-- R2: JOB FILL RATE
-- =========================================================
-- Definition:
-- A job is filled when at least one accepted proposal exists.
--
-- Fill Rate =
-- (Filled Jobs / Total Jobs) * 100
--
-- A CTE evaluates EXISTS for each job first.
-- The outer query aggregates the resulting 0/1 values.

PRINT 'R2 - JOB FILL RATE';

;WITH JobStatusSummary AS
(
    SELECT
        j.job_id,

        CASE
            WHEN EXISTS
            (
                SELECT 1
                FROM dbo.Proposal p
                WHERE
                    p.job_id = j.job_id
                    AND p.status = 'Accepted'
            )
            THEN 1
            ELSE 0
        END AS is_filled

    FROM dbo.Job j
)

SELECT
    COUNT(*) AS total_jobs,

    SUM(is_filled) AS filled_jobs,

    COUNT(*) - SUM(is_filled) AS unfilled_jobs,

    CAST
    (
        SUM(is_filled) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS fill_rate_percentage

FROM JobStatusSummary;
GO


-- =========================================================
-- R2 - ADDITIONAL JOB STATUS BREAKDOWN
-- =========================================================

PRINT 'R2 - JOB STATUS BREAKDOWN';

SELECT
    status AS job_status,
    COUNT(*) AS total_jobs

FROM dbo.Job

GROUP BY status

ORDER BY status;
GO


-- =========================================================
-- R3: SKILL DEMAND COMPARED WITH SKILL SUPPLY
-- =========================================================
-- Skill Demand:
-- Number of distinct jobs requiring a skill.
--
-- Skill Supply:
-- Number of distinct freelancers possessing a skill.
--
-- LEFT JOIN keeps skills visible even if demand or supply
-- is zero.

PRINT 'R3 - SKILL DEMAND VS SKILL SUPPLY';

SELECT
    s.skill_id,

    s.skill_name,

    ISNULL(d.demand_count, 0) AS skill_demand,

    ISNULL(sup.supply_count, 0) AS skill_supply,

    ISNULL(d.demand_count, 0)
        - ISNULL(sup.supply_count, 0)
        AS demand_supply_difference

FROM dbo.Skill s

LEFT JOIN
(
    SELECT
        skill_id,

        COUNT(DISTINCT job_id) AS demand_count

    FROM dbo.JobSkill

    GROUP BY skill_id

) d
    ON s.skill_id = d.skill_id

LEFT JOIN
(
    SELECT
        skill_id,

        COUNT(DISTINCT freelancer_id) AS supply_count

    FROM dbo.FreelancerSkill

    GROUP BY skill_id

) sup
    ON s.skill_id = sup.skill_id

ORDER BY
    skill_demand DESC,
    skill_supply ASC,
    s.skill_name;
GO


-- =========================================================
-- 4. ADDITIONAL VERIFICATION
-- =========================================================

-- Verify the freelancer performance view.

PRINT 'VERIFICATION - FREELANCER PERFORMANCE VIEW';

SELECT
    freelancer_id,
    full_name,
    total_paid_amount,
    total_commission,
    net_earnings,
    average_rating,
    total_reviews

FROM dbo.vw_FreelancerPerformance

ORDER BY
    net_earnings DESC,
    average_rating DESC;
GO


-- Verify accepted proposals per job.
-- No job should have more than one accepted proposal.

PRINT 'VERIFICATION - ACCEPTED PROPOSALS PER JOB';

SELECT
    job_id,
    COUNT(*) AS accepted_proposal_count

FROM dbo.Proposal

WHERE status = 'Accepted'

GROUP BY job_id

ORDER BY job_id;
GO


-- Verify that the view exists.

PRINT 'VERIFICATION - REPORTING VIEW';

SELECT
    name AS view_name,
    type_desc

FROM sys.objects

WHERE
    object_id = OBJECT_ID('dbo.vw_FreelancerPerformance');
GO


PRINT 'Reporting script execution completed.';
GO
