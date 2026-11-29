-- migrate:up
CREATE TABLE IF NOT EXISTS command_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE SET NULL,
  slack_user_id TEXT NOT NULL,
  command TEXT NOT NULL,
  raw_input TEXT NOT NULL,
  channel_id TEXT,
  thread_ts TEXT,
  succeeded BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_command_logs_slack_user_created ON command_logs (slack_user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_command_logs_user_id ON command_logs (user_id) WHERE user_id IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_command_logs_command_created ON command_logs (command, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_command_logs_created_at ON command_logs (created_at DESC);

-- migrate:down
DROP TABLE IF EXISTS command_logs;
