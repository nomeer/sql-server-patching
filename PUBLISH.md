# Publishing this repository to GitHub

Create the empty repository on GitHub (private recommended, the notes contain server names), then:

```bash
cd sql-server-2022-patching
git init -b main
git add .
git commit -m "Initial commit: runbook and scripts"
git remote add origin https://github.com/<your-account-or-org>/sql-server-2022-patching.git
git push -u origin main
```

With the GitHub CLI instead:

```bash
gh repo create <your-account-or-org>/sql-server-2022-patching --private --source=. --remote=origin --push
```

Before pushing, check that no keys (.snk), backups, logs or configuration files with passwords are in the folder (git status).
