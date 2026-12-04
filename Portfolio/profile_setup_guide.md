# GitHub, LinkedIn & GitHub Pages Completion Checklist (Q4 Parts C & D)

Use this checklist on your logged-in GitHub and LinkedIn accounts before your live faculty evaluation:

## 1. GitHub Profile Setup (`https://github.com/daizygoyal18`)
- [ ] Upload a professional profile photo.
- [ ] Set your **Display Name** to `Daizy Goyal` (so the GitHub API `name` field is no longer `null`).
- [ ] Add a **Bio** including your university name and at least 2 skills (e.g., `BTech CSE @ K.R. Mangalam University | Bash, Python, Git & Web Development`).
- [ ] Create your special Profile README repository named **`daizygoyal18`** (public, with a `README.md` containing a skills table and project links including `DeveloperPortfolio`).
- [ ] Pin **`DeveloperPortfolio`** on your GitHub profile page (`Customize your pins` -> select `DeveloperPortfolio`).
- [ ] Take a full screenshot of your GitHub profile page and save it as: `Screenshots/github_profile.png`.

## 2. LinkedIn Profile Setup
- [ ] Upload a professional profile photo.
- [ ] Update your **Headline** with your university name and 2+ skills (e.g., `BTech CSE Student at K.R. Mangalam University | Python, Bash Scripting, Git & Web Basics`).
- [ ] Fill in the **Education** section (`K.R. Mangalam University`, B.Tech CSE, `2026-2030`).
- [ ] Add **`DeveloperPortfolio`** under **Projects** with the GitHub link: `https://github.com/daizygoyal18/DeveloperPortfolio`.
- [ ] Take a screenshot of your LinkedIn profile and save it as: `Screenshots/linkedin_profile.png`.

## 3. Deploy GitHub Pages (`index.html`)
- [ ] Push all commits to `main`: `git push origin main`
- [ ] Open repository **Settings** -> **Pages**
- [ ] Under **Build and deployment** -> **Source**: `Deploy from a branch`
- [ ] Select Branch: `main` and folder: `/ (root)` -> Click **Save**
- [ ] Wait 2–3 minutes and verify live site at: `https://daizygoyal18.github.io/DeveloperPortfolio`

## 4. Commit Screenshots on Your Mac
```bash
git add Screenshots/github_profile.png Screenshots/linkedin_profile.png
git commit -m "docs: add GitHub and LinkedIn profile screenshots"
git push origin main
```
