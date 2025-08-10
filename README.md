# DevOps Internship: Version-Controlled Project (Python)

This repository is a ready-to-use example project for **Task 4: Build a Version-Controlled DevOps Project with Git**.

What is included:
- `main` branch → production-ready example (created by running init script)
- `dev` branch → development branch
- `feature/add-greeting` → example feature branch
- Proper commits, tags and example PR template
- `README.md`, `.gitignore`, `CHANGELOG.md`, `LICENSE`, and docs in markdown
- A small Python app and unit test

## Quick setup (recommended)
1. Extract the zip.
2. Open a terminal in the extracted folder.
3. Make the init script executable:
   ```bash
   chmod +x init_repo.sh
   ```
4. Run the script to initialize a Git repository with example branches, commits and a tag:
   ```bash
   ./init_repo.sh
   ```
5. Create a GitHub repo and follow steps to push the `main` branch:
   ```bash
   git remote add origin https://github.com/<your-username>/<your-repo>.git
   git push -u origin main
   git push origin --all
   git push origin --tags
   ```

## Files to look at
- `app/main.py` — small Python app (prints greeting / basic HTTP server option)
- `tests/test_main.py` — simple pytest test
- `docs/TASK.md` — task documentation and hints (as requested)
- `.github/pull_request_template.md` — PR template example
- `init_repo.sh` — script to create commits, branches, and tags for demo

## Notes
This zip does **not** contain an actual `.git` history. Run `./init_repo.sh` to create the git repo locally with the example commit history (author info is editable inside the script).
