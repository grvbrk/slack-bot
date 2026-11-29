-- migrate:up
CREATE TYPE TASK_STATUS AS ENUM('PENDING', 'IN_PROGRESS', 'DONE', 'ARCHIVED');

CREATE TABLE IF NOT EXISTS tasks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  content TEXT NOT NULL,
  status TASK_STATUS NOT NULL DEFAULT 'PENDING',
  requested_by_user_id UUID REFERENCES users(id) ON DELETE SET NULL,
  requested_by_slack_id TEXT,
  department DEPARTMENT,
  channel_id TEXT,
  thread_ts TEXT,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  completed_at TIMESTAMP WITH TIME ZONE
);

CREATE INDEX IF NOT EXISTS idx_tasks_status_created_at ON tasks (status, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_tasks_completed_at ON tasks (completed_at DESC) WHERE completed_at IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_tasks_requested_by_user_id ON tasks (requested_by_user_id) WHERE requested_by_user_id IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_tasks_requested_by_slack_id ON tasks (requested_by_slack_id) WHERE requested_by_slack_id IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_tasks_department_status ON tasks (department, status) WHERE department IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_tasks_channel_thread ON tasks (channel_id, thread_ts) WHERE thread_ts IS NOT NULL;

-- migrate:down
DROP TABLE IF EXISTS tasks;
DROP TYPE IF EXISTS TASK_STATUS;
