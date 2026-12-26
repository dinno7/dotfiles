require "nvchad.mappings"
-- add yours here
local map = vim.keymap.set
local nomap = vim.keymap.del

-- Keep printable Visual-mode mappings out of Select mode for snippet placeholders.
nomap("s", "<leader>/") -- NvChad comment mapping

-- NOTE: Have j and k navigate visual lines rather than logical ones
map("n", "j", function()
  return vim.v.count == 0 and "gj" or "j"
end, { expr = true })
map("n", "k", function()
  return vim.v.count == 0 and "gk" or "k"
end, { expr = true })

-- NOTE: Centered screen before go insert mode by `o` or `O`
map("n", "o", "zzo")
map("n", "O", "zzO")

-- NOTE: Keep window centered when going up/down
-- Run both commands together so Snacks cannot animate the intermediate view.
for _, key in ipairs { "<C-d>", "<C-u>" } do
  map("n", key, function()
    local count = vim.v.count > 0 and tostring(vim.v.count) or ""
    vim.cmd.normal { count .. vim.keycode(key) .. "zz", bang = true }
  end)
end

-- NOTE: Keep window centered when search next or previous
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- NOTE: Jump to matching pair easily in normal mode
map({ "n", "x" }, "<Tab>", "%", { desc = "Jump to matching pair easily in normal mode" })

-- NOTE: Word cases
map("i", "<c-t>", "<esc>b~lea", { desc = "Word-cases turn the current word into title case" })
map("i", "<c-u>", "<esc>viw~ea", { desc = "Word-cases Toggle the current word into upper case" })

-- NOTE: Paste without overwriting register
map("x", "p", '"_dP')

-- NOTE: Paste last thing yanked, not deleted
map("n", "yp", '"0p')
map("n", "yP", '"0P')

-- NOTE: Change text without overwriting register
map({ "n", "x" }, "x", '"_x')

-- NOTE: Search for highlighted text in buffer
map("x", "//", 'y/<C-R>"<CR>', { desc = "Search for highlighted text" })

-- NOTE: Copy file paths
map("n", "<leader>cf", '<cmd>let @+ = expand("%")<CR>', { desc = "Copy File Name" })
map("n", "<leader>cc", '<cmd>let @+ = expand("%:p")<CR>', { desc = "Copy File Path" })

-- NOTE: Fix lsp bug with macro mode
map("n", "q", "", { desc = "Remove q to go macro mode" })
map("n", "Q", "q", { desc = "Mapping macro mode to Q" })

-- NOTE: Save file without auto-formatting
map("n", "<leader>sn", "<cmd>noautocmd w <CR>", { desc = "Save file without auto-formatting" })

map(
  "n",
  "<leader>cd",
  ":lcd %:p:h<CR>:pwd<CR>",
  { desc = "Change current working directory locally and print cwd after that" }
)

-- NOTE: Select whole file
map("n", "<M-a>", "ggVG", { desc = "Select whole file" })

-- NOTE: Copy whole file
map("n", "<leader>ya", "<cmd>%y+<CR>", { desc = "Copy whole file" })

-- NOTE: LSP format
map("n", "<leader>ii", function()
  vim.lsp.buf.format { async = true }
end, { desc = "LSP formatting" })

-- NOTE: Close all buffers stuff
map("n", "<leader>Q", function()
  require("nvchad.tabufline").closeBufs_at_direction "left"
  require("nvchad.tabufline").closeBufs_at_direction "right"
end, { desc = "Close all other buffers" })

nomap("n", "<leader>x")
map("n", "<leader>q", function()
  require("nvchad.tabufline").close_buffer()
end, { desc = "Close buffer" })

-- NOTE: Reselect the text that has just been pasted
map("n", "<leader>V", "`[V`]", { desc = "Reselect the text that has just been pasted" })

-- NOTE: Resize split windows with arrows
map("n", "<A-Up>", "<C-W>+", { desc = "Resize Horizontal Split Down" })
map("n", "<A-Down>", "<C-W>-", { desc = "Resize Horizontal Split Up" })
map("n", "<A-Right>", "<C-W>>", { desc = "Resize Vertical Split Down" })
map("n", "<A-Left>", "<C-W><", { desc = "Resize Vertical Split Up" })

-- NOTE: Split windows keymaps
map("n", "<leader>sv", "<C-W>v", { desc = "Split window vertically" })
map("n", "<leader>sh", "<C-W>s", { desc = "Split window horizontally" })
map("n", "<leader>sx", "<C-W>q", { desc = "Close split windows" })
map("n", "<leader>se", "<C-W>=", { desc = "Make split windows equal width & height" })
map("n", "<leader>sm", "<cmd>NvimTreeClose<CR><C-W>_<C-W>|", { desc = "Maximize window width & height" })
map("n", "<leader>s=", "<C-W>=", { desc = "Make split windows equal width & height" })

-- NOTE: Tabs
map("n", "<leader>tn", "<cmd> tabnew<CR>", { desc = "Open new tab" })
map("n", "<leader>tx", "<cmd> tabclose<CR>", { desc = "Close current tab" }) --
map("n", "<leader>tk", "<cmd> tabn<CR>", { desc = "Go to next tab" }) --
map("n", "<leader>tj", "<cmd> tabp<CR>", { desc = "Go to previous tab" }) --

-- NOTE: Buffers
nomap("n", "<leader>b")
map("n", "<leader>bn", "<cmd> enew<CR>", { desc = "Open new tab" })
map("n", "<leader>bx", "<cmd> bd<CR>", { desc = "Close current tab" }) --
map("n", "<leader>bk", "<cmd> bn<CR>", { desc = "Go to next tab" }) --
map("n", "<leader>bj", "<cmd> bp<CR>", { desc = "Go to previous tab" }) --

-- NOTE: Set tmux-navigator keymaps -> Make compatible Nvim with Tmux
map({ "n", "v", "t" }, "<C-h>", "<cmd>NvimTmuxNavigateLeft<CR>", { desc = "Window left" })
map({ "n", "v", "t" }, "<C-j>", "<cmd>NvimTmuxNavigateDown<CR>", { desc = "Window down" })
map({ "n", "v", "t" }, "<C-k>", "<cmd>NvimTmuxNavigateUp<CR>", { desc = "Window up" })
map({ "n", "v", "t" }, "<C-l>", "<Cmd>NvimTmuxNavigateRight<CR>", { desc = "Window right" })
map({ "n", "v", "t" }, "<C-\\>", "<Cmd>NvimTmuxNavigateLastActive<CR>", { desc = "Window up" })

-- NOTE: Navigate between buffers with ctrl + alt + j/k
-- map("n", "<A-C-K>", function()
--   require("nvchad.tabufline").next()
-- end, { desc = "Buffer - goto next" })
-- map("n", "<A-C-J>", function()
--   require("nvchad.tabufline").prev()
-- end, { desc = "Buffer - goto prev" })

-- NOTE: Enter new line in normal mode
map("n", "<leader>o", "o<ESC>", { desc = "New-line below" })
map("n", "<leader>O", "O<ESC>", { desc = "New-line top" })

-- NOTE: Indent with just one > and < in normal mode
map("n", "<", "<<", { desc = "Indent backward" })
map("n", ">", ">>", { desc = "Indent forward" })
map("x", ">", ">gv", { desc = "Being in visual mode when indent to right" })
map("x", "<", "<gv", { desc = "Being in visual mode when indent to right" })

-- NOTE: Go to start and end of the line with shift + H/L in normal and visual mode
map({ "n", "x" }, "H", "^", { desc = "Go to the first char at line" })
map({ "n", "x" }, "L", "$", { desc = "Go to the last char at line" })

-- NOTE: Aliases for exit from normal mode
map("i", "jk", "<ESC>", { desc = "escape insert mode", nowait = true })
map("i", "jj", "<ESC>", { desc = "escape insert mode", nowait = true })
map("i", "kk", "<ESC>", { desc = "escape insert mode", nowait = true })

-- NOTE: Add ctrl + v as paste in insert mode
map("i", "<M-C-V>", "<C-v>", { desc = "Map c-v to alt + ctrl + v" })
map("i", "<C-v>", "<ESC>pa", { desc = "Paste after cursor" })

-- NOTE: Copy current line with ctrl + c in normal and insert and visual mode
map("i", "<C-c>", "<CMD>yank<CR>", { desc = "Copy current line" })
map({ "n", "v" }, "<C-c>", ":yank<CR>", { desc = "Copy current line" })

-- NOTE: Cut line in insert mode
map("i", "<C-x>", "<esc>0Da")

-- NOTE: Save file with ctrl + s
map({ "n", "i", "v" }, "<C-s>", "<CMD>w<CR>", { desc = "Save file" })

-- NOTE: Undo with ctrl + z
map({ "i", "n", "v" }, "<C-z>", "<cmd>undo<cr>", { desc = "Undo" })

-- NOTE: Delete word after cursor in insert mode
map("i", "<C-Del>", "<ESC>ldwha", { desc = "Delete word after cursor" })

-- NOTE: Inlay hint
map("n", "<leader>hh", function()
  local currentState = vim.lsp.inlay_hint.is_enabled()
  vim.lsp.inlay_hint.enable(not currentState)
  if currentState then
    vim.notify("Inlay hint is disabled", vim.log.levels.INFO)
  else
    vim.notify("Inlay hint is enabled", vim.log.levels.INFO)
  end
end, { desc = "Toggle inlay hint" })

-- NOTE: Add bash shortcuts for command line
map("c", "<C-a>", "<Home>")
map("c", "<C-h>", "<Left>")
map("c", "<C-l>", "<Right>")
map("c", "<M-h>", "<S-Left>")
map("c", "<M-l>", "<S-Right>")

-- Map leader-r to do a global replace of a word
map("n", "<leader>rw", [[*N:%s/<C-R>=expand("<cword>")<CR>/]], { desc = "Replace word in buffer" })
map("x", "<leader>rr", function()
  local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = vim.fn.mode() })
  local pattern = vim.fn.escape(table.concat(lines, "\n"), [[\/]]):gsub("\n", [[\n]])
  vim.api.nvim_feedkeys(vim.keycode("<Esc>") .. [[:%s/\V\C]] .. pattern .. "/", "ni", false)
end, { desc = "Replace selection in buffer" })
map("n", "<leader>rs", "<cmd>restart<CR>", { desc = "Restart Neovim" })

--
-- NOTE: PLUGINS
--

-- NOTE: Toggle NvimTree
map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle NvimTree" })

-- NOTE: Terminal

nomap("n", "<leader>h")
nomap({ "n", "t" }, "<A-h>")
map({ "n", "t" }, "<A-b>", function()
  require("nvchad.term").toggle { pos = "sp", id = "htoggleTerm" }
end, { desc = "terminal toggleable horizontal term" })

-- NOTE: Todos
map("n", "]t", function()
  require("todo-comments").jump_next { keywords = { "TODO", "FIX", "FIXME", "BUG", "FIXIT", "ISSUE" } }
end, { desc = "Next todo comment" })
map("n", "[t", function()
  require("todo-comments").jump_prev { keywords = { "TODO", "FIX", "FIXME", "BUG", "FIXIT", "ISSUE" } }
end, { desc = "Previous todo comment" })
map("n", "<leader>tt", ":TodoTelescope keywords=TODO,FIX,FIXME,BUG,FIXIT,ISSUE<CR>", { desc = "[L]ist of todos" })

-- NOTE: UFO(pkg) folding:
map("n", "zR", function()
  require("ufo").openAllFolds()
end, { desc = "UFO Open all folds" })
map("n", "zM", function()
  require("ufo").closeAllFolds()
end, { desc = "UFO Close all folds" })
map("n", "zk", function()
  require("ufo").peekFoldedLinesUnderCursor()
end, { desc = "UFO Show fold preview" })

-- NOTE: Context
map("n", "gC", function()
  require("treesitter-context").go_to_context(vim.v.count1)
end, { silent = true, desc = "Go to top context" })

-- NOTE: Text Case
map({ "n", "x" }, "<leader>tc", "<cmd>TextCaseOpenTelescope<CR>", { desc = "Telescope see all available text cases" })

-- NOTE: Telescope
map("n", "<leader>mm", "<cmd>Telescope marks<CR>", { desc = "Telescope see all marks" })
map("n", "<leader>dd", "<cmd>Telescope diagnostics bufnr=0<CR>", { desc = "Telescope show buffer diagnostics" })
map("n", "<leader>rr", ":Telescope registers<CR>", { desc = "Telescope show Registers" })
map("n", "<leader>kk", ":Telescope keymaps<CR>", { desc = "Telescope show Keymaps" })
map("n", "<leader>tb", "<cmd>Telescope builtin<CR>", { desc = "Telescope see builtin features" })

-- NOTE: LspSaga
map({ "n", "x" }, "gd", "<cmd>Lspsaga peek_definition<CR>", { desc = "LSP definition" })
map({ "n", "x" }, "gD", function()
  vim.lsp.buf.definition()
end, { desc = "LSP go to definition" })
map({ "n", "x" }, "gr", "<cmd>Lspsaga finder ref<CR>", { desc = "LSP show refrences" })
map({ "n", "x" }, "gi", "<cmd>Lspsaga finder imp<CR>", { desc = "LSP implementation" })
map({ "n", "x" }, "gt", "<cmd>Lspsaga finder tyd<CR>", { desc = "LSP definition type" })
map(
  { "n", "x" },
  "gf",
  "<cmd>Lspsaga finder<CR>",
  { desc = "LSP show definition, references, implementation, type definition" }
)
map({ "n", "x" }, "gn", "<cmd>Lspsaga incoming_calls<CR>", { desc = "LSP show incomming calls" })
map({ "n", "x" }, "go", "<cmd>Lspsaga outgoing_calls<CR>", { desc = "LSP show outgoing calls" })
map({ "n", "x" }, "gp", "<cmd>Lspsaga peek_definition<CR>", { desc = "LSP peek definition" })
map({ "n", "x" }, "gpt", "<cmd>Lspsaga peek_type_definition<CR>", { desc = "LSP type peek definition" })
map("n", "gl", "<cmd>Lspsaga outline<CR>", { desc = "LSP show outline" })
map({ "n", "x" }, "<leader>lr", "<cmd>lsp restart<CR>", { desc = "LSP restart lsp" })
map("n", "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", { desc = "LSP jump to next diagnostic in buffer" })
map("n", "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", { desc = "LSP jump to prev diagnostic in buffer" })
map("n", "]e", function()
  require("lspsaga.diagnostic"):goto_next { severity = vim.diagnostic.severity.ERROR }
end, { desc = "LSP jump to next error diagnostic in buffer" })
map("n", "[e", function()
  require("lspsaga.diagnostic"):goto_prev { severity = vim.diagnostic.severity.ERROR }
end, { desc = "LSP jump to prev error diagnostic in buffer" })
map({ "n", "x" }, "<leader>ra", "<cmd>Lspsaga rename<CR>", { desc = "LSP smart rename" })
map({ "n", "x" }, "<leader>ca", "<cmd>Lspsaga code_action<CR>", { desc = "LSP see available code actions" })
map({ "n", "x" }, "K", "<cmd>Lspsaga hover_doc<CR>", { desc = "LSP See hover doc" })
map("n", "<leader>K", function()
  local diagnostics = vim.diagnostic.get(0, { lnum = vim.fn.line "." - 1 })
  if #diagnostics > 0 then
    require("lspsaga.diagnostic.show"):show_diagnostics { line = true }
  else
    local winid = require("ufo").peekFoldedLinesUnderCursor()
    if not winid then
      -- vim.lsp.buf.hover()
      require("lspsaga.hover"):render_hover_doc()
    end
  end
end, { desc = "Show errors if exist, else show fold preview, else Show documentation for what is under cursor" })

-- NOTE: Gitsigns
-- Lazy proxy: `gitsigns.<fn>` resolves to a wrapper that requires the plugin on first use,
-- so this file does not force-load gitsigns at startup.
local gitsigns = setmetatable({}, {
  __index = function(_, name)
    return function(...)
      return require("gitsigns")[name](...)
    end
  end,
})

-- Navigation
map("n", "]g", function()
  gitsigns.nav_hunk "next"
end)

map("n", "[g", function()
  gitsigns.nav_hunk "prev"
end)

-- Actions
map("n", "<leader>gs", gitsigns.stage_hunk, { desc = "[S]tage Hunk" })
map("x", "<leader>gs", function()
  gitsigns.stage_hunk { vim.fn.line ".", vim.fn.line "v" }
end, { desc = "[S]tage Hunk" })
map("n", "<leader>gS", gitsigns.stage_buffer, { desc = "[S]tage Buffer" })

map("n", "<leader>gr", gitsigns.reset_hunk, { desc = "[R]eset Hunk" })
map("x", "<leader>gr", function()
  gitsigns.reset_hunk { vim.fn.line ".", vim.fn.line "v" }
end, { desc = "[R]eset Hunk" })
map("n", "<leader>gR", gitsigns.reset_buffer, { desc = "[R]eset Buffer" })

map("n", "<leader>gp", gitsigns.preview_hunk, { desc = "[P]review Hunk" })
map("x", "<leader>gp", function()
  gitsigns.preview_hunk { vim.fn.line ".", vim.fn.line "v" }
end, { desc = "[P]review Hunk" })
map("n", "<leader>gi", gitsigns.preview_hunk_inline, { desc = "[P]review Hunk Inline" })

map("n", "<leader>gb", function()
  gitsigns.blame_line { full = true }
end, {
  desc = "[B]lame line",
})

map("n", "[[", "<cmd>bprevious<CR>", { desc = "Go to previous buffer" })
map("n", "]]", "<cmd>bnext<CR>", { desc = "Go to next buffer" })

map("n", "<leader>gd", gitsigns.diffthis, {
  desc = "[D]iff this",
})
map("n", "<leader>gD", function()
  gitsigns.diffthis "~"
end, {
  desc = "[D]iff this",
})

map("n", "<leader>gQ", function()
  gitsigns.setqflist "all"
end, { desc = "[S]etqflist all" })
map("n", "<leader>gq", gitsigns.setqflist, { desc = "[S]etqflist" })

-- Toggles
map("n", "<leader>gt", gitsigns.toggle_current_line_blame, { desc = "[T]oggle current line blame" })
map("n", "<leader>gw", gitsigns.toggle_word_diff, { desc = "[T]oggle word diff" })
map({ "o", "x", "n" }, "gv", gitsigns.select_hunk, { desc = "[S]elect Hunk" })

-- NOTE:  Multicursor
-- Lazy proxy: requires multicursor-nvim on first use instead of at startup
local mc = setmetatable({}, {
  __index = function(_, name)
    return function(...)
      return require("multicursor-nvim")[name](...)
    end
  end,
})
map({ "n", "x" }, "<A-C-k>", function()
  mc.lineAddCursor(-1)
end)
map({ "n", "x" }, "<A-C-j>", function()
  mc.lineAddCursor(1)
end)
map({ "n", "x" }, "<leader>k", function()
  mc.lineSkipCursor(-1)
end)
map({ "n", "x" }, "<leader>j", function()
  mc.lineSkipCursor(1)
end)

-- Add or skip adding a new cursor by matching word/selection
nomap("n", "<C-n>")
map({ "n", "x" }, "<C-n>", function()
  mc.matchAddCursor(1)
end)
map({ "n", "x" }, "<C-S-n>", function()
  mc.matchAddCursor(-1)
end)
map({ "n", "x" }, "<leader>s", function()
  mc.matchSkipCursor(1)
end)
map({ "n", "x" }, "<leader>S", function()
  mc.matchSkipCursor(-1)
end)

-- Add and remove cursors with control + left click.
map("n", "<c-leftmouse>", mc.handleMouse)
map("n", "<c-leftdrag>", mc.handleMouseDrag)
map("n", "<c-leftrelease>", mc.handleMouseRelease)
-- Disable and enable cursors.
map({ "n", "x" }, "<c-q>", mc.toggleCursor)
