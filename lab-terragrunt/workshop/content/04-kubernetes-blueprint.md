---
title: Inspect the Kubernetes Environment Blueprint
---

Generate the three environment stacks and inspect their dependency graph. These commands do not need a cluster or provider downloads.

```terminal:execute
command: cd ~/exercises/terragrunt-labs/kubernetes/live && terragrunt stack generate && terragrunt find --filter 'type=unit' && terragrunt dag graph
```

```terminal:execute
command: cat .terragrunt-stack/staging/.terragrunt-stack/app/terragrunt.values.hcl .terragrunt-stack/staging/.terragrunt-stack/app/terragrunt.autoinclude.hcl
```

- Verify six units: a namespace and an app in each of dev, staging, and prod.
- Find the two staging replicas and trace the app's dependency on the namespace.
- Run `terragrunt stack clean` when done. This section did not apply any resources.

This browser workshop intentionally does not provide Docker or Kubernetes credentials. To deploy the full capstone on your own kind cluster, follow `kubernetes/README.md` from the course's downloadable lab bundle. End the Educates session when you're finished.
