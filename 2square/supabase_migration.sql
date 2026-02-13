-- ============================================
-- CLERK + SUPABASE MIGRATION SCRIPT
-- Run this in Supabase SQL Editor
-- ============================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ============================================
-- USER PROFILES TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS user_profiles (
    id TEXT PRIMARY KEY,  -- Clerk user ID (e.g., user_2abc...)
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    subscription_tier TEXT NOT NULL DEFAULT 'free'
        CHECK (subscription_tier IN ('free', 'basic', 'pro')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================
-- TASKS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS tasks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id TEXT NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
    title TEXT NOT NULL CHECK (LENGTH(title) >= 3 AND LENGTH(title) <= 200),
    task_description TEXT CHECK (LENGTH(task_description) <= 1000),
    category TEXT NOT NULL CHECK (category IN ('Work', 'Personal', 'Health')),
    state TEXT NOT NULL CHECK (state IN ('not_started', 'in_progress', 'completed')),
    is_focus BOOLEAN NOT NULL DEFAULT FALSE,
    priority_order SMALLINT NOT NULL DEFAULT 0,
    is_queued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    completed_at TIMESTAMPTZ
);

-- Unique constraint: only one in_progress task per user
CREATE UNIQUE INDEX IF NOT EXISTS idx_tasks_one_in_progress
    ON tasks(user_id) WHERE state = 'in_progress';

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_tasks_user_id ON tasks(user_id);
CREATE INDEX IF NOT EXISTS idx_tasks_user_state ON tasks(user_id, state);
CREATE INDEX IF NOT EXISTS idx_tasks_user_focus ON tasks(user_id) WHERE is_focus = TRUE;
CREATE INDEX IF NOT EXISTS idx_tasks_user_queued ON tasks(user_id) WHERE is_queued = TRUE;
CREATE INDEX IF NOT EXISTS idx_tasks_created_at ON tasks(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_tasks_priority_order ON tasks(user_id, priority_order);

-- ============================================
-- BRAIN DUMPS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS brain_dumps (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id TEXT NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    input_type TEXT NOT NULL CHECK (input_type IN ('voice', 'text')),
    duration REAL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    extracted_tasks_count SMALLINT NOT NULL DEFAULT 0,
    ai_summary TEXT,
    ai_extracted_tasks JSONB,
    ai_processed_at TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS idx_brain_dumps_user_id ON brain_dumps(user_id);
CREATE INDEX IF NOT EXISTS idx_brain_dumps_created_at ON brain_dumps(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_brain_dumps_needs_processing
    ON brain_dumps(user_id) WHERE ai_processed_at IS NULL AND LENGTH(content) > 50;

-- ============================================
-- TIME ENTRIES TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS time_entries (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    task_id UUID NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
    user_id TEXT NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
    start_time TIMESTAMPTZ NOT NULL,
    end_time TIMESTAMPTZ,
    total_duration REAL NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_time_entries_task_id ON time_entries(task_id);
CREATE INDEX IF NOT EXISTS idx_time_entries_user_id ON time_entries(user_id);
CREATE INDEX IF NOT EXISTS idx_time_entries_start_time ON time_entries(start_time DESC);

-- ============================================
-- UPDATED_AT TRIGGERS
-- ============================================
CREATE OR REPLACE FUNCTION trigger_set_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS set_updated_at_user_profiles ON user_profiles;
CREATE TRIGGER set_updated_at_user_profiles
    BEFORE UPDATE ON user_profiles
    FOR EACH ROW
    EXECUTE FUNCTION trigger_set_updated_at();

DROP TRIGGER IF EXISTS set_updated_at_tasks ON tasks;
CREATE TRIGGER set_updated_at_tasks
    BEFORE UPDATE ON tasks
    FOR EACH ROW
    EXECUTE FUNCTION trigger_set_updated_at();

DROP TRIGGER IF EXISTS set_updated_at_brain_dumps ON brain_dumps;
CREATE TRIGGER set_updated_at_brain_dumps
    BEFORE UPDATE ON brain_dumps
    FOR EACH ROW
    EXECUTE FUNCTION trigger_set_updated_at();

-- ============================================
-- ROW LEVEL SECURITY (RLS)
-- ============================================

-- Enable RLS on all tables
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE time_entries ENABLE ROW LEVEL SECURITY;
ALTER TABLE brain_dumps ENABLE ROW LEVEL SECURITY;

-- Helper function to extract Clerk user_id from JWT
CREATE OR REPLACE FUNCTION auth.user_id()
RETURNS TEXT AS $$
    SELECT COALESCE(
        current_setting('request.jwt.claims', true)::json->>'user_id',
        ''
    );
$$ LANGUAGE sql STABLE;

-- ============================================
-- RLS POLICIES FOR USER_PROFILES
-- ============================================
DROP POLICY IF EXISTS "Users can view own profile" ON user_profiles;
CREATE POLICY "Users can view own profile"
    ON user_profiles FOR SELECT
    USING (id = auth.user_id());

DROP POLICY IF EXISTS "Users can update own profile" ON user_profiles;
CREATE POLICY "Users can update own profile"
    ON user_profiles FOR UPDATE
    USING (id = auth.user_id());

DROP POLICY IF EXISTS "Users can insert own profile" ON user_profiles;
CREATE POLICY "Users can insert own profile"
    ON user_profiles FOR INSERT
    WITH CHECK (id = auth.user_id());

-- ============================================
-- RLS POLICIES FOR TASKS
-- ============================================
DROP POLICY IF EXISTS "Users can view own tasks" ON tasks;
CREATE POLICY "Users can view own tasks"
    ON tasks FOR SELECT
    USING (user_id = auth.user_id());

DROP POLICY IF EXISTS "Users can insert own tasks" ON tasks;
CREATE POLICY "Users can insert own tasks"
    ON tasks FOR INSERT
    WITH CHECK (user_id = auth.user_id());

DROP POLICY IF EXISTS "Users can update own tasks" ON tasks;
CREATE POLICY "Users can update own tasks"
    ON tasks FOR UPDATE
    USING (user_id = auth.user_id());

DROP POLICY IF EXISTS "Users can delete own tasks" ON tasks;
CREATE POLICY "Users can delete own tasks"
    ON tasks FOR DELETE
    USING (user_id = auth.user_id());

-- ============================================
-- RLS POLICIES FOR BRAIN_DUMPS
-- ============================================
DROP POLICY IF EXISTS "Users can view own brain dumps" ON brain_dumps;
CREATE POLICY "Users can view own brain dumps"
    ON brain_dumps FOR SELECT
    USING (user_id = auth.user_id());

DROP POLICY IF EXISTS "Users can insert own brain dumps" ON brain_dumps;
CREATE POLICY "Users can insert own brain dumps"
    ON brain_dumps FOR INSERT
    WITH CHECK (user_id = auth.user_id());

DROP POLICY IF EXISTS "Users can update own brain dumps" ON brain_dumps;
CREATE POLICY "Users can update own brain dumps"
    ON brain_dumps FOR UPDATE
    USING (user_id = auth.user_id());

DROP POLICY IF EXISTS "Users can delete own brain dumps" ON brain_dumps;
CREATE POLICY "Users can delete own brain dumps"
    ON brain_dumps FOR DELETE
    USING (user_id = auth.user_id());

-- ============================================
-- RLS POLICIES FOR TIME_ENTRIES
-- ============================================
DROP POLICY IF EXISTS "Users can view own time entries" ON time_entries;
CREATE POLICY "Users can view own time entries"
    ON time_entries FOR SELECT
    USING (user_id = auth.user_id());

DROP POLICY IF EXISTS "Users can insert own time entries" ON time_entries;
CREATE POLICY "Users can insert own time entries"
    ON time_entries FOR INSERT
    WITH CHECK (user_id = auth.user_id());

DROP POLICY IF EXISTS "Users can update own time entries" ON time_entries;
CREATE POLICY "Users can update own time entries"
    ON time_entries FOR UPDATE
    USING (user_id = auth.user_id());

DROP POLICY IF EXISTS "Users can delete own time entries" ON time_entries;
CREATE POLICY "Users can delete own time entries"
    ON time_entries FOR DELETE
    USING (user_id = auth.user_id());

-- ============================================
-- VERIFICATION QUERIES
-- ============================================

-- Test if auth.user_id() function works (run after configuring Clerk JWT)
-- SELECT auth.user_id();

-- Verify tables were created
-- SELECT table_name FROM information_schema.tables
-- WHERE table_schema = 'public'
-- AND table_name IN ('user_profiles', 'tasks', 'brain_dumps', 'time_entries');

-- Check RLS is enabled
-- SELECT tablename, rowsecurity FROM pg_tables
-- WHERE schemaname = 'public'
-- AND tablename IN ('user_profiles', 'tasks', 'brain_dumps', 'time_entries');
