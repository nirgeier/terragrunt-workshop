---
title: Inspect a Unit Before Applying
---

- The message module declares the resource, variable, and output.
- `service/terragrunt.hcl` selects that module and passes `Hello from dev`.
- The named `root` include controls the backend and writes generated Terraform files.

```terminal:execute
command: cd ~/exercises/terragrunt-labs/basics/live/dev && cat service/terragrunt.hcl && terragrunt --working-dir ./service render --format json
```

```terminal:execute
command: terragrunt --working-dir ./service plan
```

Expect a plan to add one `terraform_data` resource. Compare the source directory with `service/.terragrunt-cache/` in the terminal. Backend configuration is generated in the cache; resource state will be stored separately under `basics/.state/live/dev/service/`.
