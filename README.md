# Windows 11 Virtual PC (GitHub Codespace)

Spin up a Windows 11 virtual machine inside a GitHub Codespace using the [`dockur/windows`](https://github.com/dockur/windows) Docker image. No local installs needed — everything runs in your Codespace container.

## Quick Start

1. Open this repository in a GitHub Codespace.
2. Run the setup script:

```bash
./setup-windows-vm.sh
```

3. Open the **PORTS** tab, find port **8006**, and click the web "Open in Browser" icon.
4. Click **Connect** on the noVNC screen and wait for Windows to install (first boot takes ~5-10 minutes).

## Watch progress

```bash
docker logs windows-vm -f
```

## Access details

| Service  | Port  | Notes                              |
|----------|-------|------------------------------------|
| noVNC    | 8006  | Browser-based desktop viewer       |
| RDP      | 3389  | Remote Desktop Protocol            |

## Requirements

- A GitHub account with Codespace usage enabled.
- The script will auto-install Docker if it is missing (Linux-based Codespace only).