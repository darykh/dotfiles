local opt = vim.opt

-- Numérotation
opt.number = true
opt.relativenumber = true

-- Affichage
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.showmode = false
opt.cmdheight = 1
opt.pumheight = 10

-- Indentation
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true

-- Recherche
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Fichiers et buffers
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.autowrite = true
opt.confirm = true

-- Fenêtres
opt.splitright = true
opt.splitbelow = true

-- Interaction
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.updatetime = 250
opt.timeoutlen = 400

-- Complétion
opt.completeopt = { "menu", "menuone", "noselect" }

-- Ligne de statut
opt.laststatus = 3

-- Caractères invisibles
opt.list = true
opt.listchars = {
  tab = "» ",
  trail = "·",
  nbsp = "␣",
}
