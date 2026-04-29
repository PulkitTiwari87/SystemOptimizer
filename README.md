# 🚀 System Optimizer Toolkit

![License](https://img.shields.io/badge/License-MIT-blue.svg)
![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Linux%20%7C%20macOS-lightgrey.svg)
![Language](https://img.shields.io/badge/Language-PowerShell%20%7C%20Bash%20%7C%20Zsh-green.svg)

A safe, modular, cross-platform system optimization toolkit designed to improve performance without harming system stability. 

---

## ✨ Features

- **Cross-Platform Compatibility:** Native scripts for Windows (PowerShell), Linux (Bash), and macOS (Bash/Zsh).
- **Temporary File Cleanup:** Safely cleans caches, temporary files, and prefetch logs to free up valuable disk space.
- **Background Process Optimization (Gaming Mode):** Identifies and provides interactive prompts to close heavy, non-critical background applications (e.g., Discord, Spotify, Chrome) to maximize RAM and CPU availability.
- **Startup Manager:** Inspects startup applications and services across all OS environments to help you diagnose slow boot times.
- **Resource Monitor:** Quickly view the largest RAM consumers and get a snapshot of overall system utilization.
- **Universal Logging:** Every action is securely logged in the `logs/` directory for transparency and auditing.

---

## 📁 Repository Structure

```text
SystemOptimizer/
├── start.bat             # Main launcher for Windows
├── start.sh              # Main launcher for Linux & macOS
├── README.md             # Project documentation
├── windows/              # Windows-specific PowerShell scripts
│   ├── menu.ps1          # Interactive CLI menu
│   ├── cleaner.ps1       # Temp files & disk cleanup
│   ├── process.ps1       # Background apps & gaming mode
│   ├── startup.ps1       # Startup apps manager
│   └── utils.ps1         # Logging utilities
├── linux/                # Linux-specific Bash scripts
│   ├── menu.sh
│   ├── cleaner.sh
│   ├── process.sh
│   ├── startup.sh
│   └── utils.sh
├── macos/                # macOS-specific Bash/Zsh scripts
│   ├── menu.sh
│   ├── cleaner.sh
│   ├── process.sh
│   ├── startup.sh
│   └── utils.sh
└── logs/                 # Auto-generated directory for execution logs
```

---

## 🚀 Getting Started

### 🪟 Windows Setup

1. Clone or download this repository.
2. Navigate to the `SystemOptimizer` directory.
3. Double-click the `start.bat` file.
4. The script will automatically request **Administrator privileges** to ensure full access to temporary files (like `C:\Windows\Temp`) and system processes.
5. Follow the interactive PowerShell CLI menu to optimize your system.

### 🐧 Linux & 🍎 macOS Setup

1. Open your terminal and clone the repository.
2. Navigate to the `SystemOptimizer` directory.
3. Make the launcher script executable (if not already):
   ```bash
   chmod +x start.sh
   ```
4. Run the launcher script:
   ```bash
   ./start.sh
   ```
5. The script will automatically detect whether you are on a Linux or macOS (Darwin) environment and route you to the correct interactive menu.
6. **Note for Linux Users:** For "Deep Clean" functions (which invoke package manager cleanups like `apt clean`), you may be prompted for your `sudo` password.

---

## 🛡️ Safety Mechanisms

We prioritize system stability above all else:

- **Dry-Run Mode:** For temporary file cleanup, you can always choose `DryRun` to preview how much space will be freed without actually deleting anything.
- **Interactive Prompts:** The Process Optimizer explicitly asks before terminating any application, preventing accidental data loss in active programs.
- **No System Processes:** The scripts strictly target a predefined list of non-critical user-space applications (browsers, chat clients, game launchers).
- **Read-Only Startup Manager:** Startup modifications are set to read-only via script; the toolkit explicitly guides you to use native, safe GUI interfaces to disable services.

---

## 📝 Logging

To ensure complete transparency, every action taken by the toolkit (including skipped operations and dry-runs) is recorded.
Logs are automatically generated daily and stored in the `logs/` directory with the naming convention: `optimization_YYYY-MM-DD.log`.

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](https://github.com/PulkitTiwari87/SystemOptimizer/issues).

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request
