
/*
===========================================================
PROJECT  : Gig Workforce and Freelance Talent Marketplace
SPRINT   : Sprint 1
FILE     : 02_insert_sample_data.sql
DATABASE : Gig_Workforce_DB

PURPOSE:
1. Insert sample data into all nine tables.
2. Maintain referential integrity.
3. Demonstrate identity column handling.
4. Provide sufficient data for reports and testing.

EXPECTED RECORDS:
Client             : 5
Freelancer         : 5
Skill              : 10
FreelancerSkill    : 20
Job                : 15
JobSkill           : 25
Proposal           : 20
Contract           : 8
Review             : 6

RUN ONCE AFTER 01_create_tables.sql.
===========================================================
*/

USE Gig_Workforce_DB;
GO

SET NOCOUNT ON;
SET XACT_ABORT ON;
GO

-- Prevent accidental duplicate execution.
IF EXISTS (SELECT 1 FROM Client)
   OR EXISTS (SELECT 1 FROM Freelancer)
   OR EXISTS (SELECT 1 FROM Skill)
   OR EXISTS (SELECT 1 FROM Job)
   OR EXISTS (SELECT 1 FROM Proposal)
   OR EXISTS (SELECT 1 FROM Contract)
   OR EXISTS (SELECT 1 FROM Review)
BEGIN
    THROW 50001,
    'Sample data already exists. Do not execute this script again without clearing the sample data.',
    1;
END;
GO

BEGIN TRY

    BEGIN TRANSACTION;

    -- ===================================================
    -- 1. CLIENT (5 RECORDS)
    -- ===================================================

    SET IDENTITY_INSERT Client ON;

    INSERT INTO Client
    (client_id, full_name, email, phone, company_name)
    VALUES
    (1, 'Arun Kumar', 'arun@techcorp.com', '9876500001', 'TechCorp'),
    (2, 'Priya Sharma', 'priya@innovate.com', '9876500002', 'Innovate Solutions'),
    (3, 'Rahul Verma', 'rahul@digitalhub.com', '9876500003', 'Digital Hub'),
    (4, 'Meena Raj', 'meena@cloudworks.com', '9876500004', 'CloudWorks'),
    (5, 'Karthik S', 'karthik@startup.com', '9876500005', 'Startup Labs');

    SET IDENTITY_INSERT Client OFF;

    -- ===================================================
    -- 2. FREELANCER (5 RECORDS)
    -- ===================================================

    SET IDENTITY_INSERT Freelancer ON;

    INSERT INTO Freelancer
    (freelancer_id, full_name, email, phone,
     experience_years, hourly_rate)
    VALUES
    (1, 'Sanjay Kumar', 'sanjay@example.com', '9000000001', 5, 800.00),
    (2, 'Ananya Rao', 'ananya@example.com', '9000000002', 4, 700.00),
    (3, 'Vikram Singh', 'vikram@example.com', '9000000003', 7, 1200.00),
    (4, 'Divya Nair', 'divya@example.com', '9000000004', 3, 600.00),
    (5, 'Rohit Das', 'rohit@example.com', '9000000005', 6, 950.00);

    SET IDENTITY_INSERT Freelancer OFF;

    -- ===================================================
    -- 3. SKILL (10 RECORDS)
    -- ===================================================

    SET IDENTITY_INSERT Skill ON;

    INSERT INTO Skill
    (skill_id, skill_name, description)
    VALUES
    (1, 'Python', 'Python programming and development'),
    (2, 'SQL', 'Relational database querying'),
    (3, 'Java', 'Java application development'),
    (4, 'JavaScript', 'Frontend and backend scripting'),
    (5, 'React', 'Frontend user interface development'),
    (6, 'MongoDB', 'NoSQL database development'),
    (7, 'HTML', 'Web page structure'),
    (8, 'CSS', 'Web page styling'),
    (9, 'Data Analysis', 'Data processing and analysis'),
    (10, 'Cloud Computing', 'Cloud infrastructure and services');

    SET IDENTITY_INSERT Skill OFF;

    -- ===================================================
    -- 4. FREELANCER SKILL (20 RECORDS)
    -- ===================================================

    INSERT INTO FreelancerSkill
    (freelancer_id, skill_id, proficiency_level, years_of_experience)
    VALUES
    (1, 1, 'Advanced', 5),
    (1, 2, 'Advanced', 4),
    (1, 6, 'Intermediate', 2),
    (1, 9, 'Intermediate', 2),

    (2, 4, 'Advanced', 4),
    (2, 5, 'Advanced', 3),
    (2, 7, 'Expert', 4),
    (2, 8, 'Advanced', 3),

    (3, 3, 'Expert', 7),
    (3, 2, 'Advanced', 5),
    (3, 10, 'Advanced', 4),

    (4, 1, 'Intermediate', 3),
    (4, 4, 'Intermediate', 2),
    (4, 7, 'Advanced', 3),
    (4, 8, 'Advanced', 3),

    (5, 1, 'Advanced', 6),
    (5, 2, 'Advanced', 5),
    (5, 6, 'Advanced', 4),
    (5, 9, 'Advanced', 4),
    (5, 10, 'Intermediate', 2);

    -- ===================================================
    -- 5. JOB (15 RECORDS)
    -- ===================================================

    SET IDENTITY_INSERT Job ON;

    INSERT INTO Job
    (job_id, client_id, title, description, budget, status, deadline)
    VALUES
    (1, 1, 'Python Developer', 'Develop a Python application.', 50000, 'Filled', '2027-01-15'),
    (2, 2, 'React Developer', 'Build a React frontend.', 45000, 'Filled', '2027-01-20'),
    (3, 3, 'Java Backend Developer', 'Develop backend services.', 60000, 'Filled', '2027-01-25'),
    (4, 4, 'SQL Database Developer', 'Design and optimise SQL queries.', 35000, 'Filled', '2027-01-30'),
    (5, 5, 'Data Analyst', 'Analyse business datasets.', 40000, 'Filled', '2027-02-05'),
    (6, 1, 'MongoDB Developer', 'Create MongoDB database solutions.', 30000, 'Filled', '2027-02-10'),
    (7, 2, 'Frontend Developer', 'Develop a responsive website.', 25000, 'Filled', '2027-02-15'),
    (8, 3, 'Cloud Engineer', 'Configure cloud infrastructure.', 70000, 'Filled', '2027-02-20'),
    (9, 4, 'Python Data Analyst', 'Build data processing scripts.', 42000, 'Open', '2027-02-25'),
    (10, 5, 'JavaScript Developer', 'Develop JavaScript modules.', 32000, 'Open', '2027-03-01'),
    (11, 1, 'SQL Reporting Developer', 'Create reporting queries.', 28000, 'Open', '2027-03-05'),
    (12, 2, 'HTML CSS Developer', 'Create website layouts.', 20000, 'Open', '2027-03-10'),
    (13, 3, 'Python Automation', 'Automate business workflows.', 38000, 'Open', '2027-03-15'),
    (14, 4, 'Cloud Database Specialist', 'Manage cloud databases.', 55000, 'Open', '2027-03-20'),
    (15, 5, 'Full Stack Developer', 'Develop a full stack application.', 80000, 'Open', '2027-03-25');

    SET IDENTITY_INSERT Job OFF;

    -- ===================================================
    -- 6. JOB SKILL (25 RECORDS)
    -- ===================================================

    INSERT INTO JobSkill
    (job_id, skill_id, required_level)
    VALUES
    (1, 1, 'Advanced'),
    (1, 2, 'Intermediate'),

    (2, 4, 'Advanced'),
    (2, 5, 'Advanced'),

    (3, 3, 'Advanced'),
    (3, 2, 'Intermediate'),

    (4, 2, 'Advanced'),

    (5, 9, 'Advanced'),
    (5, 1, 'Intermediate'),

    (6, 6, 'Advanced'),
    (6, 1, 'Intermediate'),

    (7, 7, 'Advanced'),
    (7, 8, 'Advanced'),

    (8, 10, 'Advanced'),

    (9, 1, 'Advanced'),
    (9, 9, 'Intermediate'),

    (10, 4, 'Advanced'),

    (11, 2, 'Advanced'),

    (12, 7, 'Intermediate'),
    (12, 8, 'Intermediate'),

    (13, 1, 'Advanced'),

    (14, 10, 'Advanced'),
    (14, 6, 'Intermediate'),

    (15, 1, 'Advanced'),
    (15, 4, 'Advanced'),
    (15, 5, 'Advanced');

    -- ===================================================
    -- 7. PROPOSAL (20 RECORDS)
    -- ===================================================

    SET IDENTITY_INSERT Proposal ON;

    INSERT INTO Proposal
    (proposal_id, job_id, freelancer_id, proposed_amount,
     cover_letter, skill_match_score, status)
    VALUES
    (1, 1, 1, 48000, 'Experienced Python developer.', 95, 'Accepted'),
    (2, 1, 5, 49000, 'Python and database experience.', 88, 'Rejected'),

    (3, 2, 2, 43000, 'Experienced React developer.', 96, 'Accepted'),
    (4, 2, 4, 44000, 'Frontend development experience.', 80, 'Rejected'),

    (5, 3, 3, 58000, 'Experienced Java developer.', 98, 'Accepted'),
    (6, 3, 1, 59000, 'Backend and SQL experience.', 75, 'Rejected'),

    (7, 4, 1, 33000, 'SQL database development.', 90, 'Accepted'),
    (8, 4, 3, 34000, 'Advanced SQL experience.', 85, 'Rejected'),

    (9, 5, 5, 38000, 'Data analysis specialist.', 94, 'Accepted'),
    (10, 5, 4, 39000, 'Interested in data analysis.', 76, 'Rejected'),

    (11, 6, 5, 29000, 'MongoDB development experience.', 93, 'Accepted'),
    (12, 6, 1, 29500, 'Python and MongoDB experience.', 84, 'Rejected'),

    (13, 7, 2, 24000, 'Frontend development specialist.', 97, 'Accepted'),
    (14, 7, 4, 24500, 'HTML and CSS development.', 89, 'Rejected'),

    (15, 8, 3, 68000, 'Cloud infrastructure specialist.', 96, 'Accepted'),
    (16, 8, 5, 69000, 'Cloud and database experience.', 82, 'Rejected'),

    (17, 9, 1, 40000, 'Python and data analysis.', 91, 'Pending'),
    (18, 10, 2, 31000, 'JavaScript development.', 88, 'Pending'),
    (19, 11, 3, 27000, 'SQL reporting experience.', 86, 'Pending'),
    (20, 12, 4, 19000, 'HTML and CSS development.', 92, 'Pending');

    SET IDENTITY_INSERT Proposal OFF;

    -- ===================================================
    -- 8. CONTRACT (8 RECORDS)
    -- ===================================================

    SET IDENTITY_INSERT Contract ON;

    INSERT INTO Contract
    (contract_id, proposal_id, agreed_amount, status,
     offered_at, started_at, completed_at,
     payment_status, paid_amount, commission_rate,
     commission_amount, paid_at)
    VALUES
    (1, 1, 48000, 'Completed',
     '2026-12-01', '2026-12-02', '2026-12-10',
     'Paid', 48000, 10, 4800, '2026-12-11'),

    (2, 3, 43000, 'Completed',
     '2026-12-02', '2026-12-03', '2026-12-12',
     'Paid', 43000, 10, 4300, '2026-12-13'),

    (3, 5, 58000, 'Completed',
     '2026-12-03', '2026-12-04', '2026-12-14',
     'Paid', 58000, 8, 4640, '2026-12-15'),

    (4, 7, 33000, 'Completed',
     '2026-12-04', '2026-12-05', '2026-12-16',
     'Paid', 33000, 10, 3300, '2026-12-17'),

    (5, 9, 38000, 'Completed',
     '2026-12-05', '2026-12-06', '2026-12-18',
     'Paid', 38000, 8, 3040, '2026-12-19'),

    (6, 11, 29000, 'Active',
     '2026-12-06', '2026-12-07', NULL,
     'Pending', 0, 10, 0, NULL),

    (7, 13, 24000, 'Completed',
     '2026-12-07', '2026-12-08', '2026-12-20',
     'Paid', 24000, 10, 2400, '2026-12-21'),

    (8, 15, 68000, 'Offered',
     '2026-12-08', NULL, NULL,
     'Pending', 0, 8, 0, NULL);

    SET IDENTITY_INSERT Contract OFF;

    -- ===================================================
    -- 9. REVIEW (6 RECORDS)
    -- ===================================================

    SET IDENTITY_INSERT Review ON;

    INSERT INTO Review
    (review_id, contract_id, rating, comments)
    VALUES
    (1, 1, 5, 'Excellent Python development work.'),
    (2, 2, 4, 'Good frontend development.'),
    (3, 3, 5, 'Excellent Java backend delivery.'),
    (4, 4, 4, 'Good SQL database work.'),
    (5, 5, 5, 'Very good data analysis.'),
    (6, 7, 4, 'Delivered the frontend project successfully.');

    SET IDENTITY_INSERT Review OFF;

    -- ===================================================
    -- COMMIT TRANSACTION
    -- ===================================================

    COMMIT TRANSACTION;

    PRINT 'SUCCESS: All sample data inserted successfully.';

END TRY

BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    -- Ensure IDENTITY_INSERT is switched off after an error.
    BEGIN TRY
        SET IDENTITY_INSERT Client OFF;
        SET IDENTITY_INSERT Freelancer OFF;
        SET IDENTITY_INSERT Skill OFF;
        SET IDENTITY_INSERT Job OFF;
        SET IDENTITY_INSERT Proposal OFF;
        SET IDENTITY_INSERT Contract OFF;
        SET IDENTITY_INSERT Review OFF;
    END TRY
    BEGIN CATCH
        PRINT 'IDENTITY_INSERT cleanup completed where applicable.';
    END CATCH;

    PRINT 'ERROR: Sample data insertion failed.';
    PRINT ERROR_MESSAGE();

    THROW;

END CATCH;
GO

-- =====================================================
-- 10. VERIFY RECORD COUNTS
-- =====================================================

SELECT 'Client' AS TableName, COUNT(*) AS TotalRecords FROM Client
UNION ALL
SELECT 'Freelancer', COUNT(*) FROM Freelancer
UNION ALL
SELECT 'Skill', COUNT(*) FROM Skill
UNION ALL
SELECT 'FreelancerSkill', COUNT(*) FROM FreelancerSkill
UNION ALL
SELECT 'Job', COUNT(*) FROM Job
UNION ALL
SELECT 'JobSkill', COUNT(*) FROM JobSkill
UNION ALL
SELECT 'Proposal', COUNT(*) FROM Proposal
UNION ALL
SELECT 'Contract', COUNT(*) FROM Contract
UNION ALL
SELECT 'Review', COUNT(*) FROM Review
ORDER BY TableName;
GO

PRINT 'Sample data verification completed.';
GO
    
-- ============================================


USE Gig_Workforce_DB;
GO

-- A. Total records in all nine tables

SELECT 'Client' AS TableName, COUNT(*) AS TotalRecords FROM Client
UNION ALL
SELECT 'Freelancer', COUNT(*) FROM Freelancer
UNION ALL
SELECT 'Skill', COUNT(*) FROM Skill
UNION ALL
SELECT 'FreelancerSkill', COUNT(*) FROM FreelancerSkill
UNION ALL
SELECT 'Job', COUNT(*) FROM Job
UNION ALL
SELECT 'JobSkill', COUNT(*) FROM JobSkill
UNION ALL
SELECT 'Proposal', COUNT(*) FROM Proposal
UNION ALL
SELECT 'Contract', COUNT(*) FROM Contract
UNION ALL
SELECT 'Review', COUNT(*) FROM Review
ORDER BY TableName;
GO

-- B. JobSkill count per job

SELECT
    j.job_id,
    j.title,
    COUNT(js.skill_id) AS RequiredSkills
FROM Job j
LEFT JOIN JobSkill js
    ON j.job_id = js.job_id
GROUP BY j.job_id, j.title
ORDER BY j.job_id;
GO

-- C. FreelancerSkill count per freelancer

SELECT
    f.freelancer_id,
    f.full_name,
    COUNT(fs.skill_id) AS TotalSkills
FROM Freelancer f
LEFT JOIN FreelancerSkill fs
    ON f.freelancer_id = fs.freelancer_id
GROUP BY f.freelancer_id, f.full_name
ORDER BY f.freelancer_id;
GO

-- D. Check duplicate JobSkill relationships

SELECT job_id, skill_id, COUNT(*) AS DuplicateCount
FROM JobSkill
GROUP BY job_id, skill_id
HAVING COUNT(*) > 1;
GO

-- E. Check duplicate FreelancerSkill relationships

SELECT freelancer_id, skill_id, COUNT(*) AS DuplicateCount
FROM FreelancerSkill
GROUP BY freelancer_id, skill_id
HAVING COUNT(*) > 1;
GO
