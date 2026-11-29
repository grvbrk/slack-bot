-- migrate:up
CREATE TYPE WORK_SOURCE AS ENUM('MANUAL', 'CLAUDE', 'ANTIGRAVITY', 'CODEX', 'SLACK');
CREATE TYPE WORK_STATUS AS ENUM('IN_PROGRESS', 'COMPLETED', 'BLOCKED');

CREATE TABLE IF NOT EXISTS work_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  project TEXT,
  summary TEXT NOT NULL,
  details TEXT,
  source WORK_SOURCE NOT NULL DEFAULT 'MANUAL',
  status WORK_STATUS NOT NULL DEFAULT 'IN_PROGRESS',
  started_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  ended_at TIMESTAMP WITH TIME ZONE,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_work_logs_active ON work_logs (updated_at DESC) WHERE status = 'IN_PROGRESS';
CREATE INDEX IF NOT EXISTS idx_work_logs_status_started_at ON work_logs (status, started_at DESC);
CREATE INDEX IF NOT EXISTS idx_work_logs_ended_at ON work_logs (ended_at DESC) WHERE ended_at IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_work_logs_project ON work_logs (project) WHERE project IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_work_logs_source ON work_logs (source);

-- migrate:down
DROP TABLE IF EXISTS work_logs;
DROP TYPE IF EXISTS WORK_STATUS;
DROP TYPE IF EXISTS WORK_SOURCE;
