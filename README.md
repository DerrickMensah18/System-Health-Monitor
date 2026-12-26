# System Health Monitor

A lightweight, automated Linux system monitoring tool built with Bash. It collects system resource metrics, detects high resource utilization, generates timestamped health reports, and automatically removes outdated logs.

## Overview

System Health Monitor simplifies Linux system monitoring by automating routine health checks. Instead of manually executing multiple Linux commands, users can generate a comprehensive report through a single script or schedule recurring reports using Cron.

## Features

- **CPU Monitoring:** Tracks CPU utilization and idle percentage.
- **Memory Monitoring:** Collects total, used, free, and available memory.
- **Disk Monitoring:** Tracks root filesystem usage and available storage.
- **System Uptime:** Reports system uptime and boot time.
- **Process Monitoring:** Identifies the five highest CPU and memory-consuming processes.
- **Health Alerts:** Detects resource utilization exceeding predefined thresholds.
- **Automated Reporting:** Generates timestamped log files.
- **Cron Scheduling:** Supports recurring system health checks.
- **Log Retention:** Automatically removes health reports older than seven days.
- **Integration Testing:** Verifies script execution, report contents, and log retention.

## Technologies

- Bash
- Linux / Ubuntu
- Cron
- AWK
- GNU Coreutils
- Git and GitHub

## Project Structure

```
System-Health-Monitor/
├── health_monitor.sh
├── test_monitor.sh
├── reports/
├── .gitignore
└── README.md
```

## Getting Started

### Prerequisites

- Linux environment or Windows Subsystem for Linux (WSL)
- Bash
- Standard Linux command-line utilities
- Cron for automated execution

### Installation

```bash
git clone https://github.com/DerrickMensah18/System-Health-Monitor.git
cd System-Health-Monitor
chmod +x health_monitor.sh test_monitor.sh
```

### Manual Execution

```bash
./health_monitor.sh
```

Reports are automatically saved in the `reports/` directory.

### Automated Execution

Start the Cron service if it is not already running:

```bash
sudo service cron start
```

Find the absolute path to the script:

```bash
realpath health_monitor.sh
```

Open your crontab:

```bash
crontab -e
```

Add the following entry, replacing the example path with your actual script path:

```bash
*/5 * * * * /bin/bash /absolute/path/health_monitor.sh > /dev/null
```

This schedules a health report every five minutes.

To disable automated execution, comment out or remove the scheduled entry using `crontab -e`.

## Health Warning Thresholds

| Resource | Warning Threshold |
|---|---:|
| CPU utilization | 80% |
| Memory utilization | 80% |
| Disk utilization | 85% |

Thresholds can be modified in the `check_health()` function.

## Sample Output

## Sample Output

![System Health Monitor Report](assets/image.png)

The above is an abbreviated illustrative report.

## Log Retention

The monitor implements a seven-day log retention policy. During execution, it identifies and removes outdated health reports while preserving recent reports and unrelated files.

The retention period can be configured in the `cleanup_old_reports()` function.

## Testing

Run the integration testing suite:

```bash
./test_monitor.sh
```

The test suite verifies:

- Bash syntax validity
- Successful script execution
- Report generation
- Required report sections
- Automatic removal of outdated reports
- Preservation of recent and unrelated files

## System Limitations

- When executed through WSL, the monitor primarily reports metrics from the Linux environment rather than the entire Windows host.
- Cron requires the Linux environment and scheduling service to remain operational.
- Health warnings are recorded locally; external notifications are not currently supported.
- Process CPU percentages represent average usage over process lifetimes rather than instantaneous measurements.

## Future Improvements

- Email and Slack notifications
- JSON and CSV report exports
- Historical resource utilization analysis
- System monitoring dashboard
- Configurable command-line arguments
- Docker support

## Learning Outcomes

Through this project, I explored:

- Linux system administration and resource monitoring
- Process management
- Bash scripting and modular programming
- Standard streams, pipes, and redirection
- Error handling and exit statuses
- Scheduled task automation
- Log lifecycle management
- Automated integration testing

# Relevant Concepts
1. **System Health Report**: A summary of the current operational condition of a server or compuer, including resource usage, and running processes.

2. **Timestamp**: A record of exact date and time and event occurs.

3. **Hostname**: A name assigned to a computer or server for easy identification.

4. **CPU Idle**: The percentage of time the CPU spends idle rather than executing task. Specifically, it indicates how much CPU time is unused.

5. **CPU utilization**: A measure of how much CPU processing capacity is being used over a given period of time. *Note*: For purpose of this script, we calculate this as non-idle percentage, thus 100 - CPU idle.

6. **Memory (RAM)**: Temporary storage that holds the data and instructions currently needed by running programs.

7. **Memory utilization**: The percentage of a system's RAM considered in use.

8. **Available memory**: An estimate of how much RAM can be allocated to new applications without swapping.

9. **Memory utilization**: is the percentage of total usable RAM considered to be in use by the system. A main significance is to help identify memory pressure and potential resource shortages leading to performance problems. 

$$
\text{Memory utilization} = \frac{\text{Used memory}}{\text{Total memory}} \times 100
$$

10. **Disk storage**: Persistent storage used to store files, applications and operating system data.

11. **Disk capacity**: The total storage space of a disk or filesystem.

12. **Disk usage**: The amount of storage space currently occupied.

13. **Available disk space**: The storage space available for additional data.

14. **Disk utilization (space)**: The percentage of filesystem capacity occupied.

15. **Mount point**: A directory through which a filesystem is accessed.

16. **System uptime**: The amount of time a system has been running since it was last started.

17. **Downtime**: A period during which a system or service is unavailable.

18. **Availability**: The proportion of time a system or service is operational and accessible when needed.

19. **Load average**: The average number of tasks running, waiting for CPU time, or in uninterruptible sleep over a particular interval on Linux.

20. **Process CPU usage**: A measure of CPU resources consumed by an individual process.

21. **Process memory usage**: The amount or percentage of physical memory occupied by a process.

22. **Process monitoring**: Observing running processes, their states and resource consumption.

23. **Cron**: is a time-based task scheduler in Linux that automatically executes commands or scripts at specified time. It's a scheduling service.

24. **Cron job**: An individual scheduled task.

25. **Crontab**: A configuration containing scheduled tasks.
26. **Daemon**: A background process that provides a service.

## Author

**Derrick Mensah**

Computer Science Student, Berea College

[GitHub](https://github.com/DerrickMensah18)