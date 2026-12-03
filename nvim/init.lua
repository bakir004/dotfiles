require("bakeroni")
require("config.lazy")

vim.cmd 'filetype plugin indent on'
vim.cmd 'colorscheme rose-pine'

vim.g.initial_cwd = vim.fn.getcwd()

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.cmd[[ hi Normal guibg=NONE ctermbg=NONE ]]
vim.cmd[[ hi VertSplit guibg=NONE ctermbg=NONE ]]
vim.cmd[[ hi StatusLine guibg=NONE ctermbg=NONE ]]
vim.cmd[[ hi StatusLineNC guibg=NONE ctermbg=NONE ]]
vim.cmd[[ hi SignColumn guibg=NONE ctermbg=NONE ]]
vim.cmd[[ hi NormalNC guibg=NONE ctermbg=NONE ]]


vim.diagnostic.config({
  virtual_text = true,
})

-- Python LSP diagnostics are disabled; completion, hover, and navigation remain enabled.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function(args)
    vim.diagnostic.enable(false, { bufnr = args.buf })
  end,
})

-- Hide diagnostics only in the PRS/mensurflow repository.
do
  local root = vim.fn.expand("~/Desktop/fax/Semestar VII/PRS") .. "/"
  local function hide_prs_diagnostics(buf)
    local name = vim.api.nvim_buf_get_name(buf)
    if name:sub(1, #root) == root then
      vim.diagnostic.enable(false, { bufnr = buf })
    end
  end
  vim.api.nvim_create_autocmd({ "BufEnter", "BufFilePost", "LspAttach" }, {
    group = vim.api.nvim_create_augroup("PrsDisableDiagnostics", { clear = true }),
    callback = function(event) hide_prs_diagnostics(event.buf) end,
  })
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    hide_prs_diagnostics(buf)
  end
end

vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = "a"

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

if vim.fn.has('persistent_undo') == 1 then
  local undodir = vim.fn.expand('~/.undodir')
  if vim.fn.isdirectory(undodir) == 0 then
    vim.fn.mkdir(undodir, 'p', 0700)
  end
  vim.o.undodir = undodir .. '//'
  vim.o.undofile = true
end

vim.o.wrap = false

-- Keep Markdown readable in narrow windows without changing wrapping elsewhere.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
  end,
})

vim.o.clipboard = "unnamedplus"
vim.o.scrolloff = 999

vim.keymap.set("n", "<leader>r", ":source $USERPROFILE/AppData/Local/nvim/init.lua<CR>")
vim.keymap.set("n", "<Tab>", "", {noremap = true, silent = true})
vim.keymap.set('n', 'gl', function()
    vim.diagnostic.open_float({
        focusable = true,    -- Allows you to 'Tab' into the popup to scroll/copy text
        focus = true,        -- Focuses the popup when opened
        source = "always",   -- Shows if it's an ESLint, Pyright, etc. error
    })
end, { desc = "Open floating diagnostic message" })



























