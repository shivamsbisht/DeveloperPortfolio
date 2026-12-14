# ShellScripts — Bash Automation

This folder contains the two Bash scripts required by Question 2.

| Script | Purpose |
|---|---|
| `sysinfo.sh` | Prints student details, CPU information, memory usage and the top three processes by CPU |
| `backup.sh` | Creates a timestamped `.tar.gz` backup of a folder and writes a log entry |

## Making the scripts executable

Bash scripts must have execute permission before they can be run directly:

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
```

The executable bit is also recorded in Git, so a fresh clone keeps it.

## Running `sysinfo.sh`

```bash
./ShellScripts/sysinfo.sh
```

The report contains:

- a header with the student name, roll number, date and host name;
- CPU model and number of cores;
- total and used memory from `free -h`;
- the top three processes by CPU usage from `ps`, `sort` and `head`;
- the footer line `Report generated successfully.`

The real output of a successful run is saved in
[`sysinfo_output.txt`](sysinfo_output.txt). To refresh it:

```bash
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
```

## Running `backup.sh`

```bash
./ShellScripts/backup.sh ~/DeveloperPortfolio
```

The script checks that exactly one argument was supplied and that the folder
exists. It then creates:

```text
~/DeveloperPortfolio_Backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz
```

and prints the archive name and size. Each run appends a line to
`~/DeveloperPortfolio_Backups/backup.log`.

The success message has this shape:

```text
Backup created successfully.
File: <archive path>
Size: <archive size>
```

A screenshot of a real run is stored at
[`../Screenshots/backup_demo.png`](../Screenshots/backup_demo.png).

## Notes

- The scripts use only programs that are installed by default on Ubuntu
  (`bash`, `lscpu`, `free`, `ps`, `awk`, `tar`, `date`).
- They do not use `sudo` and do not modify system files.
- Backups are stored outside the repository so they are never committed.
