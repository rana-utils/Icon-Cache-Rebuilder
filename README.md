# Icon Cache Rebuilder

Fix missing, blank or wrong icons by rebuilding the Windows icon and thumbnail cache.

## Features

- Closes Explorer, clears the icon and thumbnail cache, restarts Explorer
- Refreshes the icon list automatically
- No admin rights needed

## Usage

1. Double-click `Icon_Cache_Rebuilder.bat`.
2. Press `Y`. The taskbar will flash for a few seconds.

## Requirements

- Windows 10 or 11 (most tools also work on Windows 7/8)
- PowerShell (included with Windows)
- No administrator rights needed

## Safety

- Only cache files are deleted. Windows rebuilds them automatically.
- Save your work first, because open folder windows are closed.

## Troubleshooting

| Problem | Fix |
|---|---|
| Icons are still wrong | Restart the PC once. Windows finishes rebuilding the cache on startup. |

## License

MIT
