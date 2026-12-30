# VOID Portscan

This tool is designed to search for open TCP ports.

A lightweight Bash script that interactively prompts for a target IP address and port range, probes TCP connectivity via Bash's `/dev/tcp` pseudo-device, and displays real-time progress in the terminal.

## Requirements

- **Bash** (with `/dev/tcp` support enabled)
- Network access to the target host

## Usage

```bash
chmod +x portscan.sh
./portscan.sh
