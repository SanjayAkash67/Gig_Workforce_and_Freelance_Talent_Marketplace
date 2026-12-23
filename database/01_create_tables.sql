
/*
Project : Gig Workforce and Freelance Talent Marketplace
Sprint   : Sprint 1
File     : 01_create_tables.sql
Database : Gig_Workforce_DB

Purpose:
1. Create the project database.
2. Create all nine required tables.
3. Define primary keys, foreign keys and constraints.
4. Enforce one proposal per freelancer per job.
5. Prevent more than one accepted proposal per job.
*/

-- =====================================================
-- 1. CREATE DATABASE
-- =====================================================

IF DB_ID('Gig_Workforce_DB') IS NULL
BEGIN
    CREATE DATABASE Gig_Workforce_DB;
END;
GO

USE Gig_Workforce_DB;
GO

-- =====================================================
-- 2. CLIENT
-- =====================================================

CREATE TABLE Client
(
    client_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    email NVARCHAR(150) NOT NULL UNIQUE,
    phone NVARCHAR(20),
    company_name NVARCHAR(150),
    created_at DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- =====================================================
-- 3. FREELANCER
-- =====================================================

CREATE TABLE Freelancer
(
    freelancer_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    email NVARCHAR(150) NOT NULL UNIQUE,
    phone NVARCHAR(20),
    experience_years INT NOT NULL
        CHECK (experience_years >= 0),
    hourly_rate DECIMAL(10,2) NOT NULL
        CHECK (hourly_rate >= 0),
    created_at DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- =====================================================
-- 4. SKILL
-- =====================================================

CREATE TABLE Skill
(
    skill_id INT IDENTITY(1,1) PRIMARY KEY,
    skill_name NVARCHAR(100) NOT NULL UNIQUE,
    description NVARCHAR(300)
);
GO

-- =====================================================
-- 5. FREELANCER SKILL
-- Many-to-many: Freelancer <-> Skill
-- =====================================================

CREATE TABLE FreelancerSkill
(
    freelancer_id INT NOT NULL,
    skill_id INT NOT NULL,
    proficiency_level NVARCHAR(30) NOT NULL,
    years_of_experience INT NOT NULL
        CHECK (years_of_experience >= 0),

    CONSTRAINT PK_FreelancerSkill
        PRIMARY KEY (freelancer_id, skill_id),

    CONSTRAINT FK_FreelancerSkill_Freelancer
        FOREIGN KEY (freelancer_id)
        REFERENCES Freelancer(freelancer_id),

    CONSTRAINT FK_FreelancerSkill_Skill
        FOREIGN KEY (skill_id)
        REFERENCES Skill(skill_id),

    CONSTRAINT CK_FreelancerSkill_Proficiency
        CHECK (proficiency_level IN
            ('Beginner', 'Intermediate', 'Advanced', 'Expert'))
);
GO

-- =====================================================
-- 6. JOB
-- =====================================================

CREATE TABLE Job
(
    job_id INT IDENTITY(1,1) PRIMARY KEY,
    client_id INT NOT NULL,
    title NVARCHAR(150) NOT NULL,
    description NVARCHAR(MAX) NOT NULL,
    budget DECIMAL(12,2) NOT NULL
        CHECK (budget >= 0),
    status NVARCHAR(30) NOT NULL DEFAULT 'Open',
    posted_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    deadline DATE,

    CONSTRAINT FK_Job_Client
        FOREIGN KEY (client_id)
        REFERENCES Client(client_id),

    CONSTRAINT CK_Job_Status
        CHECK (status IN ('Open', 'InProgress', 'Filled', 'Closed')),

    CONSTRAINT CK_Job_Deadline
        CHECK (deadline IS NULL OR deadline >= CAST(posted_at AS DATE))
);
GO

-- =====================================================
-- 7. JOB SKILL
-- Many-to-many: Job <-> Skill
-- =====================================================

CREATE TABLE JobSkill
(
    job_id INT NOT NULL,
    skill_id INT NOT NULL,
    required_level NVARCHAR(30) NOT NULL,

    CONSTRAINT PK_JobSkill
        PRIMARY KEY (job_id, skill_id),

    CONSTRAINT FK_JobSkill_Job
        FOREIGN KEY (job_id)
        REFERENCES Job(job_id),

    CONSTRAINT FK_JobSkill_Skill
        FOREIGN KEY (skill_id)
        REFERENCES Skill(skill_id),

    CONSTRAINT CK_JobSkill_RequiredLevel
        CHECK (required_level IN
            ('Beginner', 'Intermediate', 'Advanced', 'Expert'))
);
GO

-- =====================================================
-- 8. PROPOSAL
-- =====================================================

CREATE TABLE Proposal
(
    proposal_id INT IDENTITY(1,1) PRIMARY KEY,
    job_id INT NOT NULL,
    freelancer_id INT NOT NULL,
    proposed_amount DECIMAL(12,2) NOT NULL
        CHECK (proposed_amount >= 0),
    cover_letter NVARCHAR(1000),
    skill_match_score DECIMAL(5,2) NOT NULL
        CHECK (skill_match_score BETWEEN 0 AND 100),
    status NVARCHAR(30) NOT NULL DEFAULT 'Pending',
    submitted_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(),

    CONSTRAINT FK_Proposal_Job
        FOREIGN KEY (job_id)
        REFERENCES Job(job_id),

    CONSTRAINT FK_Proposal_Freelancer
        FOREIGN KEY (freelancer_id)
        REFERENCES Freelancer(freelancer_id),

    -- BR2: A freelancer can submit only one proposal per job.
    CONSTRAINT UQ_Proposal_Job_Freelancer
        UNIQUE (job_id, freelancer_id),

    CONSTRAINT CK_Proposal_Status
        CHECK (status IN ('Pending', 'Accepted', 'Rejected', 'Withdrawn'))
);
GO

-- BR1: Only one proposal can be accepted for a particular job.
-- The service operation will also reject the remaining proposals.

CREATE UNIQUE INDEX UX_Proposal_OneAcceptedPerJob
ON Proposal(job_id)
WHERE status = 'Accepted';
GO

-- =====================================================
-- 9. CONTRACT
-- Payment information is stored here to keep the
-- database within the nine required entities.
-- =====================================================

CREATE TABLE Contract
(
    contract_id INT IDENTITY(1,1) PRIMARY KEY,
    proposal_id INT NOT NULL UNIQUE,
    agreed_amount DECIMAL(12,2) NOT NULL
        CHECK (agreed_amount >= 0),
    status NVARCHAR(30) NOT NULL DEFAULT 'Offered',
    offered_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    started_at DATETIME2,
    completed_at DATETIME2,
    cancelled_at DATETIME2,

    payment_status NVARCHAR(30) NOT NULL DEFAULT 'Pending',
    paid_amount DECIMAL(12,2) NOT NULL DEFAULT 0
        CHECK (paid_amount >= 0),
    commission_rate DECIMAL(5,2) NOT NULL DEFAULT 0
        CHECK (commission_rate BETWEEN 0 AND 100),
    commission_amount DECIMAL(12,2) NOT NULL DEFAULT 0
        CHECK (commission_amount >= 0),
    paid_at DATETIME2,

    CONSTRAINT FK_Contract_Proposal
        FOREIGN KEY (proposal_id)
        REFERENCES Proposal(proposal_id),

    CONSTRAINT CK_Contract_Status
        CHECK (status IN ('Offered', 'Active', 'Completed', 'Cancelled')),

    CONSTRAINT CK_Contract_PaymentStatus
        CHECK (payment_status IN ('Pending', 'Paid', 'Failed', 'Refunded'))
);
GO

-- =====================================================
-- 10. REVIEW
-- =====================================================

CREATE TABLE Review
(
    review_id INT IDENTITY(1,1) PRIMARY KEY,
    contract_id INT NOT NULL UNIQUE,
    rating INT NOT NULL
        CHECK (rating BETWEEN 1 AND 5),
    comments NVARCHAR(1000),
    reviewed_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(),

    CONSTRAINT FK_Review_Contract
        FOREIGN KEY (contract_id)
        REFERENCES Contract(contract_id)
);
GO

-- =====================================================
-- 11. BASIC VERIFICATION
-- =====================================================

SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO

PRINT 'Gig_Workforce_DB tables created successfully.';
GO
