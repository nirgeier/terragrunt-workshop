# Terragrunt Units and Stacks

Practice Terragrunt units, dependencies, and stacks in a browser terminal.
No local tools or cloud credentials are required. You need a GitHub account
with access to Codespaces. Codespaces use your account's available quota and
may incur charges if you enable paid usage.

1. Open the repository on GitHub and select **Code → Codespaces → Create
   codespace on main**. Each student should create their own codespace.
2. Wait for VS Code to open in the browser and for the workshop to start.
   The first startup downloads the Educates runtime image and can take a few minutes.
3. In the **Ports** panel, find **Terragrunt Workshop (10081)** and open its
   forwarded address in your browser. Leave port visibility **Private**:
   this workspace has a terminal and is for your use only.
4. Click the version check in the first lesson to confirm the terminal works.
   Follow the exercises in order. The Kubernetes section generates and
   inspects configuration; it does not create a cluster.

If startup fails or port 10081 has not appeared, run
`bash .devcontainer/start-workshop.sh` in the Codespaces terminal and check its
output. Stop the codespace when taking a break; delete it when finished.
