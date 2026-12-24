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
