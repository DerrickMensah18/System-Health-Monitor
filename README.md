# System Health Monitor

A Bash-based system monitoring tool that generates timestamped reports of CPU usage, memory usage, disk usage, uptime and running processes.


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