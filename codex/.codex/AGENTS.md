## Custom Agent Management

You are allowed to create and maintain custom Codex agents.

### Select and delegate

- Reuse agents available in the current session. Use their exact registered names; do not assume that a TOML file on disk is already available as an agent.
- When a specialized reusable agent would help, inspect existing definitions in `~/.codex/agents/` and the project's `.codex/agents/`. Account for duplicate names and check which definition is active before relying on its settings.
- For one-off tasks, prefer an existing specialist or a built-in `worker`, `explorer`, or `default` agent with a focused task description.
- Use subagents for independent tasks when parallel work materially improves speed or quality. Handle trivial, self-contained work directly.
- Give each subagent a bounded task, relevant context, expected output, and explicit ownership. Tell agents sharing a workspace to preserve others' edits. Keep dependent work and overlapping edits sequential.
- Keep one lead responsible for integration and verification. Avoid recursive delegation unless it is explicitly assigned and supported by the current session.

### Create and maintain definitions

- Create a persistent agent only for a recurring specialization with stable instructions that existing agents do not adequately cover. A missing exact match for a one-off task is not sufficient reason to create one.
- Include non-empty `name`, `description`, and `developer_instructions`. Make the description explain when to choose the agent and keep its responsibilities narrow.
- Store project-specific agents in the project's `.codex/agents/` and reusable personal agents in `~/.codex/agents/`. Avoid accidental name collisions.
- Do not overwrite existing agent definitions without user authorization.
- Agents inherit the parent session's permissions. Do not rely on `sandbox_mode` in a custom agent file to create a separate security boundary. For review-only roles, explicitly instruct the agent not to modify files or external systems.
- After creating or changing a definition, parse it as TOML, check required fields and referenced resources, and confirm that the role is available before using it. If availability cannot be confirmed, state that limitation.
- Always report which agent definitions were created or changed and their paths.
