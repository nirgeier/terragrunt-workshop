---
title: Generate and Run an Explicit Stack
---

Unlike the existing units in `basics/live/dev`, this stack starts as a declaration. Its `unit` block chooses a catalog template, its `path` names the generated unit, and `values` supplies the message.

```terminal:execute
command: cd ~/exercises/terragrunt-labs/basics/explicit && terragrunt stack generate && cat .terragrunt-stack/message/terragrunt.values.hcl && terragrunt stack run plan
```

Review the plan and queue before confirming the apply.

```terminal:execute
command: terragrunt stack run apply
```

```terminal:execute
command: terragrunt stack output --format raw message.message && printf '\n'
```

Expect `Hello from an explicit stack`. Destroy first and wait for it to finish before cleaning the generated stack.

```terminal:execute
command: terragrunt stack run destroy && terragrunt stack clean
```
