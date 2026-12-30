---
title: Run Dependent Units and Check State
---

The consumer reads an output from the service's applied state. The graph arrow `consumer -> service` points to the prerequisite, so apply runs the service first. The consumer can use a mock for its first plan, but not for apply.

```terminal:execute
command: cd ~/exercises/terragrunt-labs/basics/live/dev && terragrunt dag graph && terragrunt run --all plan
```

Run the apply below. Review the queue and confirm when prompted. These units use only the built-in `terraform_data` resource.

```terminal:execute
command: terragrunt run --all apply
```

```terminal:execute
command: terragrunt --working-dir ./consumer output -raw message && printf '\n' && find ../../.state -name terraform.tfstate
```

Check for `Received: Hello from dev` and separate state files for `service` and `consumer`. Destroy both before continuing; the queue reverses the dependency order.

```terminal:execute
command: terragrunt run --all destroy
```
