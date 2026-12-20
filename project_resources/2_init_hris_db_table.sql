-- =======================================================================
-- 1. USERS
-- =======================================================================
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,

    role VARCHAR(50) NOT NULL
        CHECK (role IN (
            'SUPER_ADMIN',
            'HR_ADMIN',
            'TEAM_LEAD',
            'EMPLOYEE'
        )),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);


-- =======================================================================
-- 2. AUTH SESSIONS
-- =======================================================================
CREATE TABLE auth_sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL,

    token_hash VARCHAR(255) NOT NULL UNIQUE,

    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ NULL,

    device_label VARCHAR(255) NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_auth_sessions_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);

-- =======================================================================
-- 3. TEAMS
-- =======================================================================
CREATE TABLE teams (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT NULL,

    lead_employee_id UUID NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =======================================================================
-- 4. EMPLOYEES
-- =======================================================================
CREATE TABLE employees (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NULL UNIQUE,

    employee_code VARCHAR(100) NOT NULL UNIQUE,

    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,

    team_id UUID NULL,

    job_title VARCHAR(255) NOT NULL,

    employment_status VARCHAR(50) NOT NULL
        DEFAULT 'ACTIVE'
        CHECK (employment_status IN (
            'ACTIVE',
            'INACTIVE',
            'TERMINATED'
        )),

    hired_at DATE NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_employees_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE SET NULL,

    CONSTRAINT fk_employees_team
        FOREIGN KEY (team_id)
        REFERENCES teams(id)
        ON DELETE SET NULL
);

-- =======================================================================
-- 5. TEAMS FOREIGN KEY
-- =======================================================================
ALTER TABLE teams
ADD CONSTRAINT fk_teams_lead_employee
    FOREIGN KEY (lead_employee_id)
    REFERENCES employees(id)
    ON DELETE SET NULL;