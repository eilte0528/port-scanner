# Bash Port Scanner

A lightweight, dependency-free TCP port scanner written in pure Bash using `/dev/tcp` sockets and parallel background jobs.

## Concepts Practiced
- **Bash TCP Sockets (`/dev/tcp`):** Testing open ports natively in Bash without external tools like `nmap` or `nc`.
- **Parallel Execution (`&` and `wait`):** Running port checks concurrently in background subshells to drastically reduce scan time.
- **Input Validation & Stream Redirection:** Checking argument counts (`$#`), enforcing connection timeouts (`timeout`), and suppressing error noise (`2>/dev/null`).

## Usage

Make the script executable:
```bash
chmod +x scanner.sh
