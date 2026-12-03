vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local map = vim.keymap.set

-- Quitter le mode insertion plus facilement
map("i", "jk", "<Esc>", {
  desc = "Quitter le mode insertion",
})

-- Sauvegarder
map("n", "<leader>s", "<cmd>write<cr>", {
  desc = "Sauvegarder le fichier",
})

-- Fermer le buffer ou Neovim
map("n", "<leader>q", "<cmd>quit<cr>", {
  desc = "Fermer la fenêtre",
})

-- Effacer le surlignage de recherche
map("n", "<Esc>", "<cmd>nohlsearch<cr>", {
  desc = "Effacer le surlignage",
})

-- Navigation entre les fenêtres
map("n", "<C-h>", "<C-w>h", {
  desc = "Fenêtre de gauche",
})

map("n", "<C-j>", "<C-w>j", {
  desc = "Fenêtre du bas",
})

map("n", "<C-k>", "<C-w>k", {
  desc = "Fenêtre du haut",
})

map("n", "<C-l>", "<C-w>l", {
  desc = "Fenêtre de droite",
})

-- Redimensionnement des fenêtres
map("n", "<C-Up>", "<cmd>resize +2<cr>", {
  desc = "Augmenter la hauteur",
})

map("n", "<C-Down>", "<cmd>resize -2<cr>", {
  desc = "Réduire la hauteur",
})

map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", {
  desc = "Réduire la largeur",
})

map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", {
  desc = "Augmenter la largeur",
})

-- Déplacer les lignes sélectionnées
map("v", "J", ":move '>+1<cr>gv=gv", {
  desc = "Déplacer la sélection vers le bas",
})

map("v", "K", ":move '<-2<cr>gv=gv", {
  desc = "Déplacer la sélection vers le haut",
})

-- Conserver la sélection après indentation
map("v", "<", "<gv", {
  desc = "Désindenter la sélection",
})

map("v", ">", ">gv", {
  desc = "Indenter la sélection",
})

-- Gestion des fenêtres
map("n", "<leader>ws", "<cmd>split<cr>", {
  desc = "Séparer horizontalement",
})

map("n", "<leader>wv", "<cmd>vsplit<cr>", {
  desc = "Séparer verticalement",
})

map("n", "<leader>wc", "<cmd>close<cr>", {
  desc = "Fermer la fenêtre",
})

map("n", "<leader>wo", "<cmd>only<cr>", {
  desc = "Garder uniquement cette fenêtre",
})

map("n", "<leader>we", "<C-w>=", {
  desc = "Équilibrer les fenêtres",
})
