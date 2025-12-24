# Amitesh' kickstart.nvim fork

Lean kickstart.nvim base with extra UX polish: dashboard, sessions, buffer tabs, Git TUI, Noice UI, and Codex assistant on top of the usual lazy.nvim, Telescope, LSP, treesitter, cmp, and gitsigns setup.

## Install
- Back up any existing config, then clone into your Neovim config directory:
  ```sh
  git clone <this-repo-url> "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
  ```
- Start `nvim` once to let `lazy.nvim` sync plugins.
- To keep multiple configs side-by-side, launch with a custom app name, e.g.:
  ```sh
  NVIM_APPNAME=nvim-kickstart nvim
  ```

## Requirements
- Neovim: latest stable or nightly
- Tools: git, make, unzip, C compiler, ripgrep, fd
- Fonts/UI: Nerd Font (enabled by default with `vim.g.have_nerd_font = true`)
- Optional: `lazygit` for the Git TUI; Codex CLI auto-installs on first use

## Plugin highlights
- UI/UX: alpha dashboard, noice + nvim-notify, bufferline tabs
- Files: neo-tree (shows dotfiles/gitignored), Telescope + fzf, ui-select
- Editing: treesitter, indent guides, autopairs, gitsigns, lint/format helpers
- LSP/Completion: mason + defaults, blink.cmp
- Debugging: nvim-dap + UI (Go-ready via dap-go)
- Sessions: auto-session (manual save/restore)
- Git: lazygit.nvim binding plus signs
- AI: codex.nvim side panel

## Keymaps
- **Leader:** space
- **Basics:** `<Esc>` clears search highlights; `<Esc><Esc>` exits terminal mode
- **Numbers:** `<leader>+` increment; `<leader>-` decrement
- **Windows/tabs:** `<leader>xv` split vertical; `<leader>xh` split horizontal; `<leader>xe` equalize; `<leader>xx` close split; `<leader>to` new tab; `<leader>tx` close tab; `<leader>tn`/`<leader>tp` next/prev tab; `<leader>tf` open current buffer in new tab; `Ctrl-h/j/k/l` move between splits
- **Files/buffers:** `\` toggle/reveal neo-tree; `<leader><leader>` buffer list
- **Search (Telescope):** `<leader>sf` files; `<leader>s.` recent files; `<leader>sh` help; `<leader>sk` keymaps; `<leader>ss` pickers; `<leader>sw` grep word; `<leader>sg` live grep; `<leader>sd` diagnostics; `<leader>sr` resume; `<leader>/` fuzzy in buffer; `<leader>s/` live grep open files; `<leader>sn` search config files
- **Diagnostics:** `<leader>q` open diagnostics in location list
- **Sessions:** `<leader>wr` restore cwd session; `<leader>ws` save session
- **Git:** `<leader>lg` open LazyGit
- **Codex:** `<leader>cc` toggle Codex panel; commands `:Codex` / `:CodexToggle`
- **LSP (per buffer):** `grn` rename; `gra` code action; `grr` references; `gri` implementations; `grd` definitions; `grD` declarations; `gO` document symbols; `gW` workspace symbols; `grt` type definitions; `<leader>th` toggle inlay hints (if supported)
- **Debugging:** `<F5>` continue/start; `<F1>/<F2>/<F3>` step into/over/out; `<leader>b` toggle breakpoint; `<leader>B` conditional breakpoint; `<F7>` toggle DAP UI
- **Dashboard buttons:** `e` new file; `SPC \` toggle explorer; `SPC sf` find file; `SPC sw` live grep; `SPC wr` restore session; `q` quit

## Tips
- `:Lazy` to view/update plugins; `:Mason` for tools; `:checkhealth` for diagnostics; `:TSUpdate` to refresh treesitter parsers.
- Experiment safely with `NVIM_APPNAME=nvim-alt nvim` to keep your main config untouched.

## Credits
Based on kickstart.nvim with customizations by Amitesh.
