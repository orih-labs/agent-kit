---
description: Team role: reviewer. Read-only diff review against spec and conventions.
mode: subagent
permissions:
  - action: edit
    resource: "*"
    effect: deny
  - action: shell
    resource: "*"
    effect: allow
---
