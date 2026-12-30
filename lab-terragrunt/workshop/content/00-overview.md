---
title: Terragrunt Units and Stacks
---

- Use the browser terminal and editor. No downloads or cloud credentials are required on your computer.
- Start with a provider-free Terraform module, wire two units together, and generate an explicit stack.
- Finish by inspecting the three-environment Kubernetes blueprint without connecting to a Kubernetes API.

Click to check the session tools:

```terminal:execute
command: export PATH="$HOME/.local/bin:$PATH" TG_TF_PATH="$HOME/.local/bin/terraform" && terragrunt --version && terraform version
```

Expect Terragrunt `1.2.4` and Terraform `1.13.5`. If you open a new terminal, run the command again in that terminal. The files are in `~/exercises/terragrunt-labs`. The commands in this workshop should be run in order.
