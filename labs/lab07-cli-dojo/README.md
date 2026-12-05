# Lab 7 — CLI dojo

Pair shemetova  shemetova · Started 14:18 · Finished 16:24

| # | Challenge | Command | Time |
|---|-----------|---------|------|
| 1 | Print the current folder | `cd` | 14:20 |
| 2 | Create nested directories | `mkdir C:\dojo\a\b\c` | 14:21 |
| 3 | Write today's date into a file | `date /t > C:\dojo\info.txt` | 14:21 |
| 4 | Append the computer name and display the file | `echo %COMPUTERNAME% >> C:\dojo\info.txt` followed by `type C:\dojo\info.txt` | 14:22 |
| 5 | Display the home folder and computer name | `echo %USERPROFILE%` and `echo %COMPUTERNAME%` | 14:22 |
| 6 | List executable files starting with "net" | `dir C:\Windows\System32\net*.exe /b /a-d` | 14:26 |
| 7 | Count DLL files in System32 | `dir C:\Windows\System32\*.dll /b /a-d \| find /c /v ""` | 14:34 |
| 8 | Display the IPv4 address and default gateway | `ipconfig \| findstr /C:"IPv4 Address" /C:"Default Gateway"` | 14:37 |
| 9 | Display the MAC address | `getmac` | 14:37 |
| 10 | Ping the default gateway exactly twice | `ping -n 2 10.0.2.1` | 14:42 |
| 11 | Find the IP address of ubuntu.com and its DNS server | `nslookup ubuntu.com` | 14:45 |
| 12 | Trace the route without name resolution | `tracert -d 8.8.8.8` | 14:49 |
| 13 | Find the PID listening on port 135 | `netstat -a -n -o \| findstr :135` | 15:06 |
| 14 | Identify the program by its PID | `tasklist /FI "PID eq 572"` | 15:07 |
| 15 | Start and terminate Notepad | `start Notepad.exe` followed by `taskkill /F /IM notepad.exe` | 16:04 |
| 16 | List svchost processes and their services | `tasklist /SVC /FI "IMAGENAME eq svchost.exe"` | 16:04 |
| 17 | List files modified in the last seven days | `forfiles /P "C:\Windows\Logs" /S /D +11/27/2026 /C "cmd /c if @isdir==FALSE echo @path"` | 16:04 |
| 18 | Display the last system boot time | `systeminfo \| findstr /C:"System Boot Time"` | 15:54 |
| 19 | Mirror a directory, exclude TXT files and save a log | `robocopy C:\dojo C:\dojo-copy /MIR /XF "*.txt" /LOG:"%TEMP%\dojo-copy.log"` | 15:35 |
| 20 | Verify protected system files without repairing them | `sfc /verifyonly` | 16:01 |

All 20 challenges were completed. The times for challenges 15–17 reflect the successful repeated or corrected executions. Challenges 18 and 20 were performed in an Administrator Command Prompt. Challenges 15–17 were also repeated in the Administrator window.

## Read the help

- 17 `forfiles ` — The `D` switch selects files based on their last modified date. I used `D +11272026` because the lab was performed on December 4, 2026. The `P` switch specifies the starting directory, and `S` searches its subdirectories. The `C` switch allows a command to be executed for each selected item. I used `@isdir==FALSE` to exclude directories and `@path` to display the full file paths.

- 19 `robocopy ` — The `MIR` switch mirrors the directory tree and is equivalent to `E` plus `PURGE`. The `XF` switch excludes files matching the specified wildcard, in this case `.txt`. The `LOG` switch saves the command output to a log file. I used `%TEMP%` as the log location because writing directly to the root of drive C resulted in an access denied error.

## Five hardest

- [evidenceoutput-for-five-hardest.txt](evidenceoutput-for-five-hardest.txt) — Raw command output of challenges 7, 13, 17, 19 and 20.

The evidence contains the following results

- Challenge 7 The number of DLL files in System32 was 3441.
- Challenge 13 TCP port 135 was listening on both IPv4 and IPv6 addresses. The owning process had PID 572.
- Challenge 17 The command displayed the full paths of files modified within the specified date range, including files in subdirectories.
- Challenge 19 Robocopy successfully mirrored the directory while excluding TXT files. The final summary showed zero failed files and two skipped files.
- Challenge 20 The verification reached 100%, and Windows Resource Protection did not find any integrity violations. This means that no integrity violations were detected in the protected Windows system files. No repair operation was performed.

The command outputs were appended to a single evidence file using the `` redirection operator. The Robocopy log was appended using the `type` command.

The evidence was transferred from the virtual machine to the host by copying the output of the `type` command and saving it as a UTF-8 text file. The original command results were preserved.

## What did not work the first time

- Challenge 11 I initially entered `nslookup ubuntu.com`. The DNS lookup failed because the domain name contained an unnecessary slash. Removing the slash resolved the issue.

- Challenge 12 I initially ran `tracert 8.8.8.8` without disabling name resolution. After reading `tracert `, I found the `-d` switch and successfully displayed the route without resolving hostnames.

- Challenges 13 and 14 I initially tried to filter `tasklist` using the port number instead of the PID. I corrected this by using `netstat` to identify the PID first and then filtering `tasklist` using `PID eq 572`.

- Challenge 15 The initial `taskkill IM notepad.exe` command could not terminate one of the Notepad processes. Adding the `F` switch allowed the process to be terminated forcefully. I then used `tasklist FI IMAGENAME eq notepad.exe` to verify that no matching processes remained.

- Challenge 16 I successfully displayed the svchost processes and their services but forgot to record the completion time. I repeated the command and recorded the time using `time t`.

- Challenge 17 My initial command contained an invalid directory path. After correcting the path, the command displayed both files and directories and returned an access denied error for MeasuredBoot. I added the `C` switch with the `@isdir==FALSE` condition to exclude directories and repeated the command in the Administrator Command Prompt.

- Challenge 19 Robocopy could not create the log file directly in the root of drive C due to insufficient permissions. Changing the log location to `%TEMP%dojo-copy.log` resolved the problem.

- Terminal issue I accidentally pasted a previous terminal transcript into Command Prompt. This interrupted the session and apparently created several empty files in the working directory because CMD interpreted the `` symbols as output redirection. These files appeared in the repeated Robocopy output.

- Evidence encoding The evidence file initially displayed unreadable characters in the text editor. I used `cmd a` and recreated the evidence file. The final output was readable in CMD, so I transferred it to the host as UTF-8 text without changing the command results.

## AI use

I used ChatGPT to receive hints, understand command syntax and switches, troubleshoot errors, and help organize the README and evidence file. I also used the built-in `` help pages to identify the required command switches.

All commands were executed by me inside the Windows virtual machine, and the recorded results were obtained from my actual terminal output.
