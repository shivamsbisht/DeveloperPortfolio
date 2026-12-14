# Linux — System Profile and Command Outputs

This folder contains the Question 1 work: the hardware profile of the Ubuntu
lab machine and the output of the required Linux commands.

## Files

| File | What it contains |
|---|---|
| `system_profile.md` | Hardware and operating system table, plus the binary number conversion working |
| `commands_output.txt` | Output of `uname -a`, `ls -la ~`, `ps aux \| head -10`, `df -h` and `free -h` |
| `collect_evidence.sh` | Helper that regenerates both files from the live machine |

## How the files were produced

The files were generated on the Ubuntu lab virtual machine, not typed by hand.
The helper script runs the same commands that are required by the brief and
writes their real output into the two files:

```bash
chmod +x Linux/collect_evidence.sh
./Linux/collect_evidence.sh
```

The values in `system_profile.md` therefore describe the machine that ran the
commands at that time. If the machine changes, run the helper again.

## Binary conversion

`system_profile.md` shows the full repeated-division working for
75 → `1001011` and the positional-weight working for 110101 → 53, followed by
a one-sentence explanation of why computers use binary.

## Screenshots

Terminal screenshots that support this section are stored in
[`../Screenshots/linux/`](../Screenshots/linux/) and listed in
[`../Screenshots/README.md`](../Screenshots/README.md).
