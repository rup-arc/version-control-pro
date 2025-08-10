# TASK 4: Build a Version-Controlled DevOps Project with Git

## Objective
Manage a DevOps project using Git best practices.

## Tools
- Git, GitHub

## Deliverables (included in this repo)
- Project repo with proper commits, branching, and tags.
- `main`, `dev`, and `feature/add-greeting` branches.
- README.md, .gitignore, and docs in markdown.
- Sample unit tests and a simple Python app.

## Hints & How to reproduce locally
1. Run `chmod +x init_repo.sh && ./init_repo.sh` to create a repo with commits/branches/tags.
2. Create a remote repository on GitHub and push as described in README.md.
3. Use a feature-branch workflow: create a branch from `dev`, open a PR to merge into `dev`, then open PR from `dev` to `main`.
4. Use `.github/pull_request_template.md` for PR descriptions and checklist.

## Interview Q&A (short answers)
1. **What is Git?** A distributed version control system.
2. **Merge vs Rebase?** Merge creates a merge commit; rebase rewrites commits to apply on top of another branch.
3. **What is a pull request?** A request to merge changes from one branch into another, often reviewed before merging.
4. **How to resolve merge conflicts?** Open the conflicted files, edit to desired content, mark resolved with `git add`, then commit or continue rebase.
5. **What are Git tags?** References to specific commits (often used for releases).
6. **What is Git workflow?** An agreed process for branching and merging (e.g., Git Flow, trunk-based).
7. **Explain git stash.** Temporarily save local changes without committing.
8. **What is .gitignore used for?** To specify files that Git should ignore.
