# System Profile

This profile was generated from the live Ubuntu lab machine on 14 December 2026 using
`lscpu`, `free -h`, `lsblk` and `uname -a`.

| Component | Specification |
|---|---|
| CPU model | Intel(R) Core(TM) Ultra 5 225H |
| CPU cores | 8 |
| Total RAM | 5.2Gi |
| Available RAM | 3.9Gi |
| Primary storage | 24G (sda, HDD (rotational virtual disk)) |
| Operating system | Ubuntu 26.04.1 LTS |
| Kernel version | 7.0.0-42-generic |

## Binary Number Representation

### Converting decimal 75 to binary

Repeated division by 2, reading the remainders from the last step to the first:

```text
75 / 2 = 37  remainder 1
37 / 2 = 18  remainder 1
18 / 2 = 9   remainder 0
 9 / 2 = 4   remainder 1
 4 / 2 = 2   remainder 0
 2 / 2 = 1   remainder 0
 1 / 2 = 0   remainder 1
```

Reading the remainders from bottom to top gives:

**75 (decimal) = 1001011 (binary)**

Check: 64 + 8 + 2 + 1 = 75.

### Converting binary 110101 to decimal

Positional weight method, working from right to left:

```text
1 1 0 1 0 1
| | | | | +-- 1 x 2^0 = 1
| | | | +---- 0 x 2^1 = 0
| | | +------ 1 x 2^2 = 4
| | +-------- 0 x 2^3 = 0
| +---------- 1 x 2^4 = 16
+------------ 1 x 2^5 = 32
```

32 + 16 + 0 + 4 + 0 + 1 = 53

**110101 (binary) = 53 (decimal)**

### Why computers use binary

Computers use binary because their electronic circuits have two reliable
states, on and off, which map directly to 1 and 0, making data simple and
reliable to store and process.

## Commands used

The commands behind this document are recorded in
[`commands_output.txt`](commands_output.txt).
