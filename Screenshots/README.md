# Screenshots

This folder holds the screenshots used as evidence in the portfolio.

## Index

| File | What it proves | Source |
|---|---|---|
| `backup_demo.png` | `ShellScripts/backup.sh` created a timestamped archive, printed its path and size, and appended a success line to `backup.log` | Ubuntu lab virtual machine |
| `github_profile.png` | GitHub profile with photo, bio (name, university and skills), profile README, repository list and contribution graph | github.com/shivamsbisht |
| `linkedin_profile.png` | LinkedIn profile card with photo, headline, university and location | linkedin.com/in/shivam-bisht-a56102441 |

The first two are referenced directly from [`../README.md`](../README.md); all
three are linked from the portfolio website.

## Evidence rules

- Every screenshot is a real capture of the machine or website named in the
  table above. None is a mockup, a re-creation or an AI-generated image.
- No screenshot is edited to change a command, a result, a date or a number.
  The only processing applied is cropping, which removes empty desktop space
  around the window.
- No password, token, phone number or other private information appears in any
  screenshot. Earlier lab captures that are not part of this folder are cited
  by their original lab file names in the course submission.

## What each screenshot shows

### `backup_demo.png`

The VMware window titled "Ubuntu 64-bit 26-10" with a terminal in
`~/DeveloperPortfolio`. The pasted block runs the backup script, lists the
newest archives and prints the last log line. The visible output includes:

```text
Backup created successfully.
File: /home/shivam5637/DeveloperPortfolio_Backups/backup_2026-12-14_21-14-31.tar.gz
Size: 60K
2026-12-14 21:14:31 | SUCCESS | /home/shivam5637/DeveloperPortfolio | .../backup_2026-12-14_21-14-31.tar.gz | 60K
```

### `github_profile.png`

The public profile page as seen by a signed-out visitor, so it shows exactly
what a recruiter or examiner would see: name, bio, profile README with the
technical skills table, repository list including `DeveloperPortfolio`, and
the contribution graph.

### `linkedin_profile.png`

The public profile page, captured from a signed-in session because LinkedIn
limits what a signed-out visitor can see. The crop shows the profile card:
photo, name, the headline (which lists Python, Java, HTML & CSS and pandas),
the K.R. Mangalam University entry, location and connection count. The
browser address bar is left in the frame so the URL is visible.
