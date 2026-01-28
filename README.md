# Mr.Terry's Neovim Configuration

A modern, cyberpunk-themed Neovim configuration optimized for C# development and terminal productivity.

## Features

### Core Enhancements
- **Plugin Manager**: [lazy.nvim](https://github.com/folke/lazy.nvim) with auto-bootstrap
- **Theme**: Tokyo Night Moon with custom cyberpunk dashboard
- **LSP Storage**: Mason LSP servers stored on external SSD to save internal storage
- **Fuzzy Finding**: Telescope with fzf integration and optimized preview layout (35/65 split)
- **File Explorer**: nvim-tree with modern UI
- **Terminal**: toggleterm for integrated terminal experience

### Language Support
- **C# Development**: Roslyn LSP with auto-formatting
- **REST API Testing**: kulala for HTTP request testing
- **General LSP**: Configured through Mason and lspconfig

### UI/UX
- **Dashboard**: Custom cyberpunk-themed startup screen with:
  - Bordered NVIM ASCII logo
  - Quick actions (Find Files, Recent Files, New File, Quit)
  - Dynamic footer with plugin stats and tech quotes
  - Tokyo Night color scheme integration
- **Flash**: Quick cursor movement
- **Lspsaga**: Enhanced LSP UI
- **Auto-pair**: Automatic bracket/quote pairing

## Prerequisites

- **Neovim**: v0.11.6 or higher
- **External Storage**: Required for Mason LSP servers
  - Mount point: `/Volumes/ExternalSSD/`
  - Mason install path: `/Volumes/ExternalSSD/nvim/mason`
- **Git**: For plugin management
- **Node.js**: For some LSP servers
- **Ripgrep**: For Telescope live grep functionality

## Installation

### 1. Clone the Repository

```bash
git clone git@github.com:ghost-lth/NeovimConfig.git ~/.config/nvim
```

### 2. Setup External Storage (macOS)

This configuration stores LSP servers on external SSD to save internal storage:

```bash
# Create Mason directory on external SSD
mkdir -p /Volumes/ExternalSSD/nvim/mason
```

**Note**: If the external SSD is not mounted, you'll see a warning when opening Neovim.

### 3. First Launch

Open Neovim to auto-install plugins:

```bash
nvim
```

lazy.nvim will automatically:
- Bootstrap itself on first run
- Install all configured plugins
- Download required dependencies

### 4. Install LSP Servers

Open Mason to install language servers:

```bash
:Mason
```

Recommended LSP servers:
- `roslyn` - C# (stores ~500-800MB on ExternalSSD)
- `lua_ls` - Lua
- `tsserver` - TypeScript/JavaScript

## Configuration Structure

```
~/.config/nvim/
├── init.lua                    # Entry point, core settings
├── lazy-lock.json              # Plugin version lock file
├── lua/
│   ├── config/
│   │   └── lazy.lua            # lazy.nvim configuration
│   └── plugins/
│       ├── autopair.lua        # Auto-pairing brackets/quotes
│       ├── dashboard.lua       # Startup screen
│       ├── flash.lua           # Quick navigation
│       ├── kulala.lua          # REST API testing
│       ├── lspconfig.lua       # LSP configuration (Mason on ExternalSSD)
│       ├── lspsaga.lua         # Enhanced LSP UI
│       ├── roslyn.lua          # C# LSP
│       ├── telescope.lua       # Fuzzy finder (35/65 layout)
│       ├── toggleterm.lua      # Terminal integration
│       ├── tokyonight.lua      # Color scheme
│       └── tree.lua            # File explorer
```

## Key Configuration Highlights

### ExternalSSD Storage
- **Location**: `lua/plugins/lspconfig.lua:5`
- **Reason**: Saves 500-800MB+ internal storage (especially for C# Roslyn LSP)
- **Warning**: Displays alert if ExternalSSD not mounted

### Telescope Layout
- **Location**: `lua/plugins/telescope.lua`
- **Layout**: 35% results / 65% preview (horizontal)
- **Optimization**: Larger preview pane for code inspection with fzf fuzzy search

### Custom Dashboard
- **Location**: `lua/plugins/dashboard.lua`
- **Design**: Bordered NVIM logo with cyberpunk aesthetic
- **Actions**: f (find), c (config), l (recent), n (new), r (rest), q (quit)
- **Footer**: Dynamic plugin count + random tech quotes

### Performance Settings
```lua
vim.o.backup = false        # No backup files
vim.o.writebackup = false   # No write backups
vim.o.swapfile = false      # No swap files
vim.opt.shadafile = "NONE"  # Disable shada for faster startup
vim.lsp.set_log_level('ERROR') # Minimal LSP logging
```

## Customization

### Change Mason Install Path

Edit `lua/plugins/lspconfig.lua`:

```lua
-- For different external drive
local mason_path = "/Volumes/YourDrive/nvim/mason"

-- For internal storage (not recommended for large LSPs)
local mason_path = vim.fn.stdpath("data") .. "/mason"
```

### Adjust Telescope Layout

Edit `lua/plugins/telescope.lua`:

```lua
layout_config = {
    horizontal = {
        width = 0.9,
        preview_width = 0.65,  -- Change preview width (0.5 = 50%)
    },
},
```

### Modify Dashboard Quotes

Edit `lua/plugins/dashboard.lua` and add to the `quotes` table.

## Platform Compatibility

### Current Support
- **macOS**: Full support with ExternalSSD configuration

### Future Plans
- **Windows/Linux**: OS-aware Mason path detection
- **Cross-platform**: Automatic detection and appropriate path configuration

## Troubleshooting

### ExternalSSD Not Mounted Warning
**Symptom**: Warning message on Neovim startup
**Solution**: Mount your external SSD or change Mason path to internal storage

### Telescope Preview Not Showing
**Fix Applied**: Commit `29d44a2` fixed missing layout configuration

### Dashboard ASCII Art Issues
**Fix Applied**: Commit `0037b95` fixed display rendering

### LSP Servers Not Installing
**Check**:
1. ExternalSSD is mounted at `/Volumes/ExternalSSD/`
2. Directory exists: `/Volumes/ExternalSSD/nvim/mason`
3. Directory is writable: `ls -la /Volumes/ExternalSSD/nvim/`

## Recent Updates

### v1.0.0 (Jan 28, 2025)
- ⚡ Optimized Telescope layout for fzf fuzzy search
- 🐛 Fixed Telescope preview not showing
- 🐛 Fixed dashboard ASCII art display issues
- ✨ Redesigned dashboard with modern cyberpunk aesthetic
- 📦 Configured Mason to use ExternalSSD for LSP storage
- 🎨 Added Tokyo Night Moon theme integration
- 🔧 Disabled LSP logs on startup for cleaner experience

## Credits

- **Author**: Mr.Terry (ghost-lth)
- **Email**: 644367822@qq.com
- **Theme**: [Tokyo Night](https://github.com/folke/tokyonight.nvim)
- **Plugin Manager**: [lazy.nvim](https://github.com/folke/lazy.nvim)

## License

Personal configuration - feel free to use and modify for your own setup.
