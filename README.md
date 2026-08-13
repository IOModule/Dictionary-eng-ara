# Dictionary eng-ara

An offline English-to-Arabic dictionary for terminal users.

Built for students, developers, and anyone who wants quick Arabic meanings without internet.

## What it does

- Translate English words to Arabic
- Work fully offline
- Run on macOS, Linux, and Windows
- Use it from terminal, Command Prompt, or PowerShell

## Why it exists

This is an I/O style utility for simple everyday lookup:

- input: an English word
- output: the Arabic meaning

Lightweight. Fast. Offline.

## Example

```bash
mean university
```

## Files

- `mean.py` - main translator
- `mean` - Unix/macOS command wrapper
- `mean.bat` - Windows command wrapper
- `install.sh` - Linux/macOS installer
- `install.ps1` - Windows PowerShell installer
- `install.bat` - Windows CMD installer
- `engAraDictionary.sql` - offline dictionary data

## Install

- macOS/Linux: `sh install.sh`
- Windows PowerShell: `powershell -ExecutionPolicy Bypass -File install.ps1`
- Windows CMD: `install.bat`

After install, just type:

```bash
mean hello
```

## Notes

- No internet required.
- Designed to be shared as a folder and used offline.
