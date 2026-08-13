mean - offline English to Arabic translator

Files in this folder:
- mean.py    Python translator
- mean       Unix/macOS command wrapper
- mean.bat   Windows command wrapper
- install.sh Linux/macOS installer
- install.ps1 Windows installer
- install.bat Windows CMD installer
- engAraDictionary.sql  Offline English-Arabic dictionary data

Usage:
- Linux/macOS: run `mean hello`
- Windows: run `mean hello`

Setup:

Linux/macOS
1. Put this folder somewhere you want to keep it.
2. Add the folder to your PATH.
   Example for bash/zsh:
   export PATH="$PATH:/Users/nasserhorr/InfoIO"
3. Make sure `mean` is executable:
   chmod +x /Users/nasserhorr/InfoIO/mean

Windows
1. Put this folder somewhere you want to keep it.
2. Add the folder to your PATH.
3. Open a new terminal.
4. Run:
   mean hello

Notes:
- The tool works offline.
- If `python3` is not available on Linux/macOS, the wrapper falls back to `python`.
- On Windows, the batch file tries `py -3` first, then `python`.

Install:
- Linux/macOS: run `sh install.sh`
- Windows PowerShell: run `powershell -ExecutionPolicy Bypass -File install.ps1`
- Windows CMD: run `install.bat`
