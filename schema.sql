
-- ============================================================
-- FIREREADY DATABASE
-- Original tables + Safety Finder restoration
-- ============================================================

-- 1. USERS
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    role TEXT NOT NULL CHECK(role IN ('admin')),
    created_at TEXT NOT NULL
);

-- 2. BOARDING HOUSE SITES
CREATE TABLE IF NOT EXISTS sites (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    code TEXT NOT NULL UNIQUE,
    title TEXT NOT NULL,
    guide TEXT NOT NULL DEFAULT '',
    contacts TEXT NOT NULL DEFAULT '',
    assembly_description TEXT NOT NULL DEFAULT '',
    latitude REAL,
    longitude REAL,
    verified INTEGER NOT NULL DEFAULT 0
        CHECK(verified IN (0,1)),
    verified_by TEXT NOT NULL DEFAULT '',
    verified_at TEXT,
    owner_approval_recorded_at TEXT,
    version INTEGER NOT NULL DEFAULT 1,
    updated_at TEXT NOT NULL
);

-- 3. KNOWLEDGE CHECK QUESTIONS
CREATE TABLE IF NOT EXISTS questions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    prompt TEXT NOT NULL,
    choices_json TEXT NOT NULL,
    correct_idx INTEGER NOT NULL,
    explanation TEXT NOT NULL
);

-- 4. KNOWLEDGE CHECK ATTEMPTS
CREATE TABLE IF NOT EXISTS attempts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    score INTEGER NOT NULL CHECK(score >= 0),
    total INTEGER NOT NULL CHECK(total > 0),
    completed_at TEXT NOT NULL
);

-- 5. BOARDING HOUSE GUIDE VERSIONS
CREATE TABLE IF NOT EXISTS guide_versions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    site_id INTEGER NOT NULL,
    version INTEGER NOT NULL,
    content_snapshot TEXT NOT NULL,
    approval_status INTEGER NOT NULL
        CHECK(approval_status IN (0,1)),
    saved_at TEXT NOT NULL,

    FOREIGN KEY(site_id)
        REFERENCES sites(id)
        ON DELETE RESTRICT,

    UNIQUE(site_id, version)
);

-- ============================================================
-- 6. SAFETY FINDER LOCATIONS
-- ADDITIONAL TABLE FOR FIRE, FLOOD AND CHAOS
-- ============================================================

CREATE TABLE IF NOT EXISTS safe_locations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,

    name TEXT NOT NULL,

    address TEXT NOT NULL,

    description TEXT NOT NULL DEFAULT '',

    incident_type TEXT NOT NULL
        CHECK(incident_type IN ('fire','flood','chaos')),

    latitude REAL NOT NULL
        CHECK(latitude >= -90 AND latitude <= 90),

    longitude REAL NOT NULL
        CHECK(longitude >= -180 AND longitude <= 180),

    verified INTEGER NOT NULL DEFAULT 0
        CHECK(verified IN (0,1)),

    verified_by TEXT NOT NULL DEFAULT '',

    is_active INTEGER NOT NULL DEFAULT 1
        CHECK(is_active IN (0,1)),

    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Faster retrieval of verified safe locations
CREATE INDEX IF NOT EXISTS idx_safe_locations_incident
ON safe_locations (
    incident_type,
    verified,
    is_active
);

-- ============================================================
-- END OF FIREREADY DATABASE
-- ============================================================
