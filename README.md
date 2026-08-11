# PowerShell System Health Monitor

A lightweight PowerShell script for monitoring basic Windows system health and generating a structured system health report.

## Overview

This project collects key system metrics using PowerShell and Windows CIM classes, evaluates disk health against predefined thresholds, and exports the collected data to CSV.

The project was created as a practical exercise focused on PowerShell scripting, system monitoring, troubleshooting, automation, and data processing.

## Features

- Collects computer name
- Collects CPU information
- Detects number of CPU cores
- Collects total physical RAM
- Calculates RAM size in GB
- Monitors the C: drive
- Calculates free disk space in GB
- Calculates percentage of free disk space
- Evaluates disk health using configurable thresholds
- Displays a human-readable system health report
- Exports collected data to CSV

## Technologies

- PowerShell
- Windows CIM / WMI
- PowerShell objects (PSCustomObject)
- CSV
- Git / GitHub

## Health Status

The disk status is evaluated using the following thresholds:

| Free space | Status |
|------------|--------|
| < 10% | CRITICAL |
| 10–20% | WARNING |
| ≥ 20% | OK |

## Example Output

```text
=================================
      SYSTEM HEALTH REPORT
=================================

Computer : DESKTOP-JB2K2G2G
CPU      : Intel(R) Core(TM) i7-9700K CPU @ 3.60GHz
Cores    : 8
RAM      : 15.91 GB
Disk C:  : 4.45% free
Free-Space : 10.54 GB / 237.05 GB
Status   : CRITICAL

=================================