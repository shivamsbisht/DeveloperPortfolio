# Developer Portfolio — Beginner Developer Ecosystem

**Shivam Singh Bisht** · BCA (Artificial Intelligence & Data Science) ·
K.R. Mangalam University, Gurugram · Semester 1 · Batch 2026–2029

A first-semester capstone repository that brings together the Linux, Bash,
Git/GitHub, REST API, documentation and career-planning work completed during
the semester.

- **Live portfolio:** https://shivamsbisht.github.io/DeveloperPortfolio/
- **GitHub:** https://github.com/shivamsbisht
- **LinkedIn:** https://www.linkedin.com/in/shivam-bisht-a56102441/

---

## What is inside

| Section | Question | What it demonstrates | Folder |
|---|---|---|---|
| System profile and Linux commands | Q1 (CO1) | Ubuntu hardware details, binary number conversion and real command output | [`Linux/`](Linux/) |
| Shell scripting and automation | Q2 (CO2) | Two executable Bash scripts with tested output | [`ShellScripts/`](ShellScripts/) |
| GitHub repository and API interaction | Q3 (CO3) | Clean commit history, real `curl` responses and `jq` extraction | [`API/`](API/) |
| Portfolio and career roadmap | Q4 (CO4) | Resume, learning roadmap, profiles, GitHub Pages site | [`Portfolio/`](Portfolio/) |

Supporting images are kept in [`Screenshots/`](Screenshots/) and indexed in
[`Screenshots/README.md`](Screenshots/README.md).

---

## Repository structure

```text
DeveloperPortfolio/
├── index.html                 Portfolio website (GitHub Pages root)
├── style.css                  Website styling
├── Linux/
│   ├── system_profile.md      Hardware table and binary conversion
│   ├── commands_output.txt    Output of the required Linux commands
│   └── collect_evidence.sh    Regenerates the two files above
├── ShellScripts/
│   ├── sysinfo.sh             System information report
│   ├── backup.sh              Timestamped folder backup
│   └── sysinfo_output.txt     Real output of a successful run
├── API/
│   ├── github_profile.json    GitHub API response
│   ├── sample_posts.json      JSONPlaceholder response
│   ├── http_status_checks.txt Observed 200 and 404 responses
│   └── api_summary.md         REST, status codes and jq explanation
├── Portfolio/
│   ├── resume.pdf             One-page technical resume
│   ├── resume.html            Printable source of the resume
│   └── learning_roadmap.md    Semester-wise learning plan
└── Screenshots/
    ├── backup_demo.png        Successful backup run
    ├── github_profile.png     GitHub profile evidence
    ├── linkedin_profile.png   LinkedIn profile evidence
    └── ...                    Supporting screenshots
```

---

## Linux section (Q1)

[`Linux/system_profile.md`](Linux/system_profile.md) records the CPU model,
cores, total and available RAM, primary storage, operating system and kernel
version in a two-column table. It also shows:

- the repeated-division working for **75 → 1001011**;
- the positional-weight working for **110101 → 53**;
- a short explanation of why computers use binary.

The real output of the required commands is saved in
[`Linux/commands_output.txt`](Linux/commands_output.txt):

```bash
ls -la ~
ps aux | head -10
df -h
free -h
```

To regenerate both files on an Ubuntu machine:

```bash
chmod +x Linux/collect_evidence.sh
./Linux/collect_evidence.sh
```

---

## Shell scripts (Q2)

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
```

### System information report

```bash
./ShellScripts/sysinfo.sh
```

Prints the student header, CPU model and cores, memory totals, the top three
processes by CPU usage, and the line `Report generated successfully.`
The captured run is in
[`ShellScripts/sysinfo_output.txt`](ShellScripts/sysinfo_output.txt).

### Folder backup

```bash
./ShellScripts/backup.sh ~/DeveloperPortfolio
```

Checks the argument and folder, creates
`~/DeveloperPortfolio_Backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz`, prints the
archive name and size, and appends a line to `backup.log`.

![Successful backup run](Screenshots/backup_demo.png)

---

## API section (Q3)

The raw responses are committed as real JSON files. They were fetched with
`curl` and inspected with `jq`:

```bash
curl https://api.github.com/users/shivamsbisht > API/github_profile.json

jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' \
  API/github_profile.json

curl https://jsonplaceholder.typicode.com/posts > API/sample_posts.json

jq length API/sample_posts.json
```

[`API/api_summary.md`](API/api_summary.md) explains what a REST API is, what
HTTP 200 and 404 mean, and what each part of the `jq` filter does.

---

## Portfolio and roadmap (Q4)

- **Resume:** [`Portfolio/resume.pdf`](Portfolio/resume.pdf) — one page with
  the GitHub and LinkedIn URLs, education, technical skills and project
  entries.
- **Roadmap:** [`Portfolio/learning_roadmap.md`](Portfolio/learning_roadmap.md)
  — Semester 1 progress, Semester 2 plans, and the Data Science / AI-ML track
  from Semester 3 onwards.
- **Profiles:** GitHub and LinkedIn are linked at the top of this page.
- **Website:** [`index.html`](index.html), published with GitHub Pages.

Everything after Semester 1 in the roadmap is a future goal, not a completed
achievement.

---

## Skills practised so far

All of these are **beginner-level** skills developed during Semester 1:

| Area | What I can do |
|---|---|
| Python | Write and run basic programs using variables, conditions, loops and functions |
| Data handling | Organise and clean simple tabular data with beginner pandas operations |
| HTML and CSS | Build and style a small responsive page |
| Linux | Navigate the file system, inspect processes, permissions and hardware |
| Bash | Write small scripts for reports and folder backups |
| Git and GitHub | Configure Git, commit, branch, merge, resolve a conflict and push |
| Markdown | Write structured project documentation |
| APIs | Fetch JSON with `curl`, read it with `jq`, and explain status codes |

---

## Screenshots

| Screenshot | Evidence |
|---|---|
| [`backup_demo.png`](Screenshots/backup_demo.png) | `backup.sh` created an archive successfully |
| [`github_profile.png`](Screenshots/github_profile.png) | GitHub bio, skills and pinned repository |
| [`linkedin_profile.png`](Screenshots/linkedin_profile.png) | LinkedIn education, headline and project |

More evidence, including earlier lab captures, is listed in
[`Screenshots/README.md`](Screenshots/README.md).

---

## Academic context

This repository was created for the **CSE103 Developer Ecosystem capstone**
(100 marks) at K.R. Mangalam University. It is individual work. The Linux
captures were taken on the Ubuntu lab virtual machine, and the screenshots
from earlier lab exercises are labelled with their original source files.
