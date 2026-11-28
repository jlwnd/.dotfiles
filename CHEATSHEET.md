# 🧑‍💻 Dotfiles Cheatsheet

This is a quick reference guide for your custom Neovim keybindings, plugin configurations, and dotfiles commands.

## 🛠️ Dotfiles Commands

*   **Install:** `curl -fsSL https://raw.githubusercontent.com/jlwnd/.dotfiles/main/install.sh | bash`
*   **Clean Install:** `.../install.sh | bash -s -- --clean` (Removes old configs, plugins, and symlinks before installing)
*   **Update:** 
    ```bash
    cd ~/.dotfiles
    git pull origin main
    ./install.sh
    ```

---

## 📝 Neovim Keybindings

*Your `<leader>` key is mapped to `<Space>`.*

### 🚀 General & Movement
*   `<C-d>` / `<C-u>`: Jump half-page down/up and perfectly center the screen.
*   `n` / `N`: Go to next/previous search result and keep it centered.
*   `<leader>q`: Open the diagnostic Quickfix list.
*   `<C-j>` / `<C-k>`: Navigate through Quickfix list errors/warnings.
*   `<leader>j` / `<leader>k`: Navigate through Location list.
*   `<C-c>`: Equivalent to `<Esc>` in Insert mode.

### ✂️ Copy, Paste, & Editing
*   `J` (Visual mode): Move the selected block of code down one line (auto-indents!).
*   `K` (Visual mode): Move the selected block of code up one line (auto-indents!).
*   `J` (Normal mode): Append the line below to the current line, but keep the cursor exactly where it was.
*   `<C-c>` (Visual mode): Yank (copy) directly to the system clipboard.
*   `<C-S-v>` (Normal mode): Paste directly from the system clipboard.
*   `<leader>f`: Format the current file (using Conform).

### 📁 File Explorer (Neo-tree)
*   `<leader>e`: Toggle the Neo-tree file explorer sidebar.
*   `<leader>o`: Focus the Neo-tree sidebar (jump into it).

### 🧾 Buffers & Windows
*   `:bd` — Close the current buffer without exiting Neovim (preferred when you want to "get out of a file").
*   `:bd!` — Force close buffer and discard unsaved changes.
*   `:buffers` or `:ls` — List open buffers.
*   `:bn` / `:bp` — Jump to next / previous buffer.
*   `:b#` — Switch to the alternate (previous) buffer.
*   `:set hidden` — Allow switching away from modified buffers without saving.
*   `:close` or `<C-w>c` — Close the current window (if using splits).
*   `:only` or `<C-w>o` — Close all other windows except the current one.

### 🔍 Search (Telescope)
*   `<leader>pf`: Find files in your current project.
*   `<C-p>`: Quick find git files.
*   `<leader>ps`: Grep/search for a specific word or string inside all files in your project.

Note: your config maps Telescope's find and grep as follows:
*   `<leader><leader>` — find files (telescope builtin.find_files)
*   `<leader>g` — live grep (telescope builtin.live_grep)
If you'd rather use the `<leader>pf` / `<C-p>` mappings shown above, you can add the appropriate keymaps to your config.

### 🌳 Syntax & Code (Treesitter & LSP)
*   `<leader>vd`: Open floating diagnostic window for the current line.
*   `gd`: Go to Definition.
*   `K`: Show hover documentation.
*   `<leader>vws`: Workspace symbol search.
*   `<leader>vca`: Code action.
*   `<leader>vrr`: View references.
*   `<leader>vrn`: Rename symbol across project.
*   `<C-h>` (Insert mode): Show signature help.

### 📝 Comments
*   `gcc`: Toggle comment on the current line.
*   `gc` (Visual mode): Toggle comment on the selected block of code.

### 🐙 Git (Gitsigns)
*   `]c` / `[c`: Jump to the next/previous git hunk (change) in the file.
*   `<leader>hp`: Preview the git diff (hunk) under the cursor in a floating window.
*   `<leader>tb`: Toggle git blame for the current line (shows who wrote the line and when).

---

## 🪟 tmux Keybindings

*Setup is [Oh my tmux!](https://github.com/gpakosz/.tmux). `<prefix>` is `C-b` (`C-a` also works).*

### 🗂️ Sessions
*   `tmux` / `tmux attach`: Start a new session / attach to an existing one (shell commands).
*   `<prefix> C-c`: Create a new session.
*   `<prefix> d`: Detach from the session (it keeps running).
*   `<prefix> s`: Pick a session from a tree.
*   `<prefix> $`: Rename the session.
*   `<prefix> C-f`: Find a session by name and switch to it.
*   `<prefix> S-Tab`: Switch to the last session.

### 🧾 Windows
*   `<prefix> c`: New window.
*   `<prefix> ,`: Rename the window.
*   `<prefix> 1`…`9`, `0`: Jump to window 1–9, or 10.
*   `<prefix> C-h`: Previous window.
*   `<prefix> Tab`: Last active window.
*   `<prefix> w`: Pick a window from a tree.
*   `<prefix> C-S-H` / `C-S-L`: Move the window left / right.
*   `<prefix> &`: Close the window (asks first).

### 🔲 Panes
*   `<prefix> -`: Split into top and bottom.
*   `<prefix> _`: Split into left and right.
*   `C-h` / `C-j` / `C-k` / `C-l` (no prefix): Move left / down / up / right between panes. Inside Neovim these keys go to Neovim, so use the prefixed version below.
*   `<prefix> h` / `j` / `k` / `l`: Move between panes.
*   `<prefix> H` / `J` / `K` / `L`: Resize the pane.
*   `<prefix> <` / `>`: Swap with the previous / next pane.
*   `<prefix> +`: Maximize the pane into its own window (press again to restore).
*   `<prefix> z`: Zoom / unzoom the pane.
*   `<prefix> Space`: Cycle through layouts.
*   `<prefix> x`: Close the pane (asks first).
*   `<prefix> C-l`: Clear the screen (since plain `C-l` moves between panes).

### 📋 Copy Mode (vi keys)
*   `<prefix> Enter` or `<prefix> [`: Enter copy mode.
*   `v`: Start selection. `C-v`: Toggle rectangle selection.
*   `y`: Copy to the system clipboard and exit.
*   `H` / `L`: Jump to the start / end of the line.
*   `/` / `?`: Search down / up. `n` / `N`: Next / previous match.
*   `Esc` or `q`: Leave copy mode.
*   `<prefix> p`: Paste. `<prefix> P`: Choose which buffer to paste.

### 💾 Plugins & Config
*   `<prefix> C-s` / `C-r`: Save / restore sessions (tmux-resurrect). Sessions are also saved every 15 minutes and restored automatically.
*   `<prefix> m`: Toggle mouse support (on by default).
*   `<prefix> e`: Edit the local config and reload it.
*   `<prefix> r`: Reload the config.
*   `<prefix> I` / `u` / `M-u`: Install / update / uninstall plugins (TPM).
*   `<prefix> ?`: List keybindings.
