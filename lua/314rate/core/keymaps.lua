-- leader key to space
vim.g.mapleader = " "
local keymap = vim.keymap.set

---------------------
-- General Keymaps --
---------------------

-- Comment
keymap("n", "<leader>/", "gcc", { desc = "Toggle Comment", remap = true })
keymap("v", "<leader>/", "gc", { desc = "Toggle comment", remap = true })

-- Clear search highlights
keymap("n", "<leader>nh", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

-- Delete single character without copying into register
keymap("n", "x", '"_x')

-- Select complete file
keymap("n", "<leader>a", "gg0vGg_", { desc = "Select all text including last word" })

-- Undotree
keymap("n", "<leader>u", "<cmd>undotree.open<CR>", { desc = "Open undo-tree" })

-- Save file
keymap("n", "<leader>w", ":w<CR>", { desc = "Save file" })
-- Close nvim
keymap("n", "<leader>q", ":wq<CR>", { desc = "Save file and close (nvim)" })

---------------------
-- FzfLua Keymaps  --
---------------------
keymap("n", "<leader>fb", "<cmd>FzfLua buffers<CR>", { desc = "Show all buffers" })
keymap("n", "<leader>ff", "<cmd>FzfLua files<CR>", { desc = "Find Files" })
keymap("n", "<leader>fr", "<cmd>FzfLua resume<CR>", { desc = "Find last file" })
keymap("n", "<leader>fs", "<cmd>FzfLua live_grep<CR>", { desc = "Find in project" })
keymap("n", "<leader>fw", "<cmd>FzfLua grep_cword<CR>", { desc = "Find word under cursor" })

-- Delete all buffers
keymap("n", "<leader>db", ":%bd<CR>", { desc = "Delete all buffers" })

-------------------------
-- Window Management   --
-------------------------
keymap("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
keymap("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
keymap("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })
keymap("n", "<leader>sn", "<cmd>vnew<CR>", { desc = "Open new empty vertical split" })
keymap("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" })
keymap("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" })
keymap("n", "<leader>bc", "<cmd>bp|sp|bn|bd<CR>", { desc = "Close current buffer" })

-- switch buffer
keymap("n", "<leader>bn", ":bn<CR>", { desc = "Switch to next buffer" })
keymap("n", "<leader>bp", ":bp<CR>", { desc = "Switch to previous buffer" })

---------------------
-- Git             --
---------------------
keymap("n", "<leader>gs", "<cmd>Git<CR>", { desc = "Git status" })

-- Diffs & History
keymap("n", "<leader>gD", "<cmd>DiffviewOpen<cr>", { desc = "Diff: Working tree" })
keymap("n", "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", { desc = "Diff: File history" })
keymap("n", "<leader>gH", "<cmd>DiffviewFileHistory<cr>", { desc = "Diff: Repo history" })
keymap("n", "<leader>gq", "<cmd>DiffviewClose<cr>", { desc = "Diff: Close" })

---------------------
-- Line Movement   --
---------------------
keymap("v", "J", ":m '>+1<CR>gv=gv")
keymap("v", "K", ":m '<-2<CR>gv=gv")

---------------------
-- Tmux Sessionizer--
---------------------
keymap("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")

---------------------
-- Obsidian Todo   --
---------------------
keymap("n", "<leader>todo", function()
	local date = os.date("%Y-%m-%d")
	vim.api.nvim_put({ "- [ ] Aufgabe 📅 due: " .. date }, "l", true, true)
end, { desc = "Insert Obsidian Todo", silent = true })

---------------------
-- Lspsaga         --
---------------------
keymap("n", "<leader>dn", "<cmd>Lspsaga diagnostic_jump_next<CR>", { desc = "Next diagnostic", silent = true })
keymap("n", "<leader>dp", "<cmd>Lspsaga show_line_diagnostics<CR>", { desc = "Show line diagnostics", silent = true })
keymap("n", "K", "<cmd>Lspsaga hover_doc<CR>", { desc = "Hover documentation", silent = true })

keymap("n", "<leader>th", function()
	vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle Inlay Hints" })

keymap("n", "<leader>cd", "<cmd>CloakDisable<cr>", { desc = "Disable Cloak" })
keymap("n", "<leader>ce", "<cmd>CloakEnable<cr>", { desc = "Enable Cloak" })
