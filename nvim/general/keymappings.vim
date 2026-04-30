" Aller au dossier de config
lua << EOF
vim.keymap.set('n', '<leader>pp', ':set path+=~/.config/nvim/<cr>:Oil ~/.config/nvim<cr>', { noremap = true })
EOF

