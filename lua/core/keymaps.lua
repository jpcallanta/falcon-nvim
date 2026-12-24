vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

-- Project (project.nvim)
vim.keymap.set("n", "<leader>Pl", "<cmd>Project<CR>", { desc = "Project list" })
vim.keymap.set("n", "<leader>Pr", "<cmd>Project add<CR>", { desc = "Project add" })
vim.keymap.set("n", "<leader>Pd", "<cmd>Project delete<CR>", { desc = "Project delete" })
vim.keymap.set("n", "<leader>Pn", "<cmd>Project recents<CR>", { desc = "Project recent" })

-- General
vim.keymap.set("n", "<C-s>", "<cmd>w<CR>", { desc = "Save file" })
vim.keymap.set("n", "<C-q>", "<cmd>q<CR>", { desc = "Quit" })
vim.keymap.set("n", "x", '"_x', { desc = "Delete without yanking" })

-- Buffers
vim.keymap.set("n", "<Tab>", "<cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<S-Tab>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>x", "<cmd>bdelete!<CR>", { desc = "Delete buffer" })
vim.keymap.set("n", "<leader>bn", "<cmd>enew<CR>", { desc = "New buffer" })
vim.keymap.set("n", "<leader>bD", function()
	local current = vim.api.nvim_get_current_buf()

	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		local is_terminal = vim.bo[buf].buftype == "terminal"

		if buf ~= current and not is_terminal and vim.bo[buf].buflisted then
			vim.api.nvim_buf_delete(buf, { force = true })
		end
	end
end, { desc = "Delete all buffers except current and terminals" })

-- Window management
vim.keymap.set("n", "<leader>v", "<C-w>v", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>h", "<C-w>s", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>xs", "<cmd>close<CR>", { desc = "Close current window" })
vim.keymap.set("n", "<leader><Up>", "<cmd>wincmd k<CR>", { desc = "Move to window above" })
vim.keymap.set("n", "<leader><Down>", "<cmd>wincmd j<CR>", { desc = "Move to window below" })
vim.keymap.set("n", "<leader><Left>", "<cmd>wincmd h<CR>", { desc = "Move to window on the left" })
vim.keymap.set("n", "<leader><Right>", "<cmd>wincmd l<CR>", { desc = "Move to window on the right" })
vim.keymap.set("n", "<leader>rw", "<cmd>vertical resize +20<CR>", { desc = "Vertical resize +20" })
vim.keymap.set("n", "<leader>rW", "<cmd>vertical resize -20<CR>", { desc = "Vertical resize -20" })
vim.keymap.set("n", "<leader>rh", "<cmd>horizontal resize +20<CR>", { desc = "Horizontal resize +20" })
vim.keymap.set("n", "<leader>rH", "<cmd>horizontal resize -20<CR>", { desc = "Horizontal resize -20" })

-- Tabs
vim.keymap.set("n", "<leader>ta", "<cmd>tabnew<CR>", { desc = "Open new tab" })
vim.keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" })
vim.keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Next tab" })
vim.keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Previous tab" })
vim.keymap.set("n", "<leader>tr", function()
	local tabname = vim.fn.input("Tab name: ")
	if tabname == "" then
		return
	end
	vim.cmd("BufferLineTabRename " .. tabname)
end, { desc = "Rename tab" })

-- Toggles
vim.keymap.set("n", "<leader>nh", "<cmd>noh<CR>", { desc = "Clear search highlights" })

-- Stay in indent mode
vim.keymap.set("v", "<", "<gv", { desc = "Decrease indent and stay in visual mode" })
vim.keymap.set("v", ">", ">gv", { desc = "Increase indent and stay in visual mode" })

-- Keep last yanked when pasting
vim.keymap.set("v", "p", '"_dP', { desc = "Paste without losing last yanked text" })

-- Diagnostic nav
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

-- Terminal
vim.keymap.set("n", "<leader>ot", "<cmd>belowright split | terminal<CR>i", { desc = "Launch Terminal below" })
vim.keymap.set("t", "<esc><esc>", "<C-\\><C-n>", { desc = "Back to normal mode" })
vim.keymap.set("n", "<leader>oT", "<cmd>terminal<CR>i", { desc = "Launch terminal current window" })
vim.keymap.set("n", "<leader>op", "<cmd>terminal<CR>ipi<CR>", { desc = "Launch Pi coding agent" })

-- Error viewing
vim.keymap.set("n", "<leader>em", "<cmd>messages<CR>", { desc = "Show message history" })
vim.keymap.set("n", "<leader>ec", "<cmd>messages clear<CR>", { desc = "Clear messages" })
vim.keymap.set("n", "<leader>eh", "<cmd>checkhealth<CR>", { desc = "Check health" })
vim.keymap.set("n", "<leader>el", "<cmd>LspInfo<CR>", { desc = "Show LSP info" })

-- Convert tabs to spaces in current buffer
vim.keymap.set("n", "<leader>ct", "<cmd>retab<CR>", { desc = "Convert tabs to spaces" })
vim.api.nvim_create_user_command("ConvertTabsToSpaces", function()
	vim.cmd("retab")
end, { desc = "Convert all tabs to spaces in the current buffer" })

-- Line endings (fileformat)
vim.keymap.set("n", "<leader>leu", "<cmd>set fileformat=unix | write<CR>", { desc = "Convert to LF (unix) and save" })
vim.keymap.set("n", "<leader>led", "<cmd>set fileformat=dos | write<CR>", { desc = "Convert to CRLF (dos) and save" })
vim.keymap.set("n", "<leader>let", function()
	vim.bo.fileformat = vim.bo.fileformat == "unix" and "dos" or "unix"
	vim.cmd("write")
end, { desc = "Toggle line ending and save" })
