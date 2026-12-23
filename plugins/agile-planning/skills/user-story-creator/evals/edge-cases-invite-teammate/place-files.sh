#!/usr/bin/env bash
# A team task app with one planned epic. The epic file gives a few product facts and leaves
# the numbers that edge cases depend on undecided, so the invitation lifetime, the seat limit
# per plan and any rate limit cannot be stated as fact. There is no issue tracker.
set -eu

git init -q -b main .
git config user.email dev@example.com
git config user.name "Dana Reyes"
git config commit.gpgsign false

mkdir -p docs/epics

cat > README.md <<'EOF'
# Taskly

Task management for small teams. People work in workspaces, and each workspace has members.
EOF

cat > docs/epics/workspaces.md <<'EOF'
# Epic 2: Workspaces

Let a team share one workspace, so that its members see the same tasks.

## Product facts

- A workspace has members with one of two roles: Admin and Member.
- Only an Admin can invite or remove people.
- The number of seats in a workspace depends on its plan. The limits per plan are defined in
  the billing epic, which is not written yet.
- An invitation is sent as an email from a no-reply address by the email service. How long an
  invitation stays valid has not been decided.
- A person can belong to more than one workspace and may or may not already have a Taskly
  account when invited.

## Stories (planned delivery order)

Titles use the form `ORDER STACK [FEATURE] Title`.

| Order | Stack | Story | Notes |
| :--- | :--- | :--- | :--- |
| 2.1 | FS | Create a workspace | The creator becomes its first Admin. |
| 2.2 | FS | Switch between workspaces | For people who belong to more than one. |
| 2.3 | FS | Invite a teammate by email | Sends the invitation. Needs a workspace to exist. |
| 2.4 | FS | Accept an invitation and join the workspace | Handles the invitee's side: following the link, signing up or in, and joining. Needs the invitation from 2.3. |
| 2.5 | FS | Remove a teammate from a workspace | Admin only. |
EOF

git add -A
git commit -q -m "Plan the workspaces epic"
