# 🚫 Trailing Spaces Remover

![Batch Script](https://img.shields.io/badge/script-batch-blue.svg)
![Platform](https://img.shields.io/badge/platform-Windows-0078D4.svg)
![Unicode](https://img.shields.io/badge/unicode-supported-brightgreen.svg)
![License](https://img.shields.io/badge/RaneKun-Open--Use--License-yellow.svg)

A simple but powerful Windows batch script that removes trailing spaces from filenames. Handles Unicode characters, special symbols, and files with exclamation marks - no software installation required!

->[Trailing space is all whitespace located at the end of a line, without any other characters following it.]<-

## ✨ Features

- 🎯 **Removes only trailing spaces** - leaves other spaces intact
- 🔤 **Unicode support** - handles international characters perfectly
- ❗ **Exclamation mark safe** - special handling for `!` in filenames
- 🛡️ **Conflict detection** - skips renaming if new name already exists
- 📁 **Processes all files** in the current folder (no subfolders)
- ⚡ **No external dependencies** - pure batch script

## 🚀 Quick Start

1. Place `remove trailing spaces.bat` in the folder with files you want to clean

2. Double-click the script

3. Watch as files with trailing spaces get renamed!


## 📁 Example

**Before:**
```
myfile    .txt          (3 trailing spaces before extension)
document .pdf           (1 trailing space)
image   .png            (2 trailing spaces)
note .txt               (1 trailing space)
```

**After:**
```
myfile.txt
document.pdf
image.png
note.txt
```
