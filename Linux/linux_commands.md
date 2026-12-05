# Q1 – Linux Commands and System Documentation

| Command | Purpose |
|---|---|
| `pwd` | Print current directory |
| `ls -la` | List files, including hidden files |
| `cd folder` | Change directory |
| `mkdir demo` | Create a directory |
| `touch file.txt` | Create an empty file |
| `cat file.txt` | Display file contents |
| `cp a.txt b.txt` | Copy a file |
| `mv a.txt folder/` | Move or rename a file |
| `rm file.txt` | Delete a file |
| `whoami` | Show current user |
| `date` | Show date and time |
| `uname -a` | Show system/kernel information |
| `df -h` | Show disk usage |
| `free -h` | Show memory usage on Linux |
| `ps aux` | List running processes |
| `grep word file` | Search text in a file |

## System profile evidence
Run from the repository root:
```bash
bash Linux/system_info.sh
bash Linux/system_info.sh | tee Linux/system_profile.txt
```
The second command stores genuine output from your own machine. Do not invent OS, username, hardware, memory, or network values.

## Reflection
After running the commands, add a short paragraph explaining which commands were easiest, what you learned from the system profile, and which command is useful for troubleshooting.
