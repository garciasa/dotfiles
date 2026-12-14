## Coder Delegation & Review Loop (Opt-In Only)
- By default, implement and edit code directly yourself.
- ONLY delegate to the `coder` subagent when the user explicitly asks to use `coder` (e.g. "use coder", "delegate to coder", or via `/coder`).
- When explicitly triggered:
  1. Delegate the implementation task to the `coder` agent with clear file boundaries and acceptance criteria, and wait for it to finish.
  2. If the `coder` subagent fails to connect or errors because the local model server is offline, immediately inform the user and complete the task yourself.
  3. Once `coder` finishes, inspect `git diff` and run relevant tests/linters yourself.
  4. If tests fail or defects exist, resume the `coder` agent with the exact error logs and fix instructions (max 3 retries).


# IMPORTANT: Please read the following instructions carefully before using the agent.
    - Do not change anything or restart system tools without permission
