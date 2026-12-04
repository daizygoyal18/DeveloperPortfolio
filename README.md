# DeveloperPortfolio

**My Beginner Developer Ecosystem Portfolio – BTech CSE**

- **Student:** Daizy Goyal
- **Roll Number:** `2601010168`
- **University & Batch:** `K.R. Mangalam University` | `2026-2030`
- **Environment:** macOS 15.5 (Apple M4, 16 GB RAM, 251 GB SSD)
- **GitHub Profile:** [https://github.com/daizygoyal18](https://github.com/daizygoyal18)
- **LinkedIn Profile:** `[LinkedIn Profile URL — update before submission]`
- **Live Portfolio Website (GitHub Pages):** [https://daizygoyal18.github.io/DeveloperPortfolio](https://daizygoyal18.github.io/DeveloperPortfolio)

---

## Repository Structure & Capstone Sections

| Section | Folder / File | Course Outcome | Contents |
|---|---|---|---|
| **Q1** | [`Linux/`](./Linux/) | CO1 | Workstation system profile ([`system_profile.md`](./Linux/system_profile.md)), binary conversions, and terminal outputs ([`commands_output.txt`](./Linux/commands_output.txt)) |
| **Q2** | [`ShellScripts/`](./ShellScripts/) | CO2 | Executable Bash automation scripts ([`sysinfo.sh`](./ShellScripts/sysinfo.sh), [`backup.sh`](./ShellScripts/backup.sh)) and sample report ([`sysinfo_output.txt`](./ShellScripts/sysinfo_output.txt)) |
| **Q3** | [`API/`](./API/) | CO3 | Live REST API responses ([`github_profile.json`](./API/github_profile.json), [`sample_posts.json`](./API/sample_posts.json)), Python fetcher ([`fetch_api.py`](./API/fetch_api.py)), and [`api_summary.md`](./API/api_summary.md) |
| **Q4** | [`Portfolio/`](./Portfolio/) & [`index.html`](./index.html) | CO4 | One-page technical resume ([`resume.pdf`](./Portfolio/resume.pdf)), [`learning_roadmap.md`](./Portfolio/learning_roadmap.md), [`profile_setup_guide.md`](./Portfolio/profile_setup_guide.md), and GitHub Pages site |
| **Evidence** | [`Screenshots/`](./Screenshots/) | All | Supporting terminal and profile screenshots |

---

## Screenshots

- **Backup Automation Demo (`Q2`):**
  ![Backup Script Demo](Screenshots/backup_demo.png)
- **GitHub Profile (`Q4`):** `Screenshots/github_profile.png` *(capture after updating GitHub bio, README repo, and pinned repos)*
- **LinkedIn Profile (`Q4`):** `Screenshots/linkedin_profile.png` *(capture after updating LinkedIn headline, education, and project entry)*

---

## Quick Run Commands (macOS / Linux)

```bash
# Q2: Run system information report
chmod +x ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh

# Q2: Run folder backup script
chmod +x ShellScripts/backup.sh
./ShellScripts/backup.sh ~/Desktop/DeveloperPortfolio

# Q3: Inspect API data
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
cat API/sample_posts.json | jq length
python3 API/fetch_api.py
```
