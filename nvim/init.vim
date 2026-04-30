source ~/.config/nvim/vim-plug/plugins.vim " Plugins Settings
source ~/.config/nvim/general/settings.vim " General Settings
source ~/.config/nvim/general/keymappings.vim " Keymappings Settings
source ~/.config/nvim/conf-plug/cocnvim.vim
source ~/.config/nvim/conf-plug/emmet.vim
source ~/.config/nvim/conf-plug/gutentags.vim
source ~/.config/nvim/conf-plug/fzf.vim
source ~/.config/nvim/conf-plug/indentline.vim
source ~/.config/nvim/conf-plug/oil.vim
source ~/.config/nvim/conf-plug/airline.vim
source ~/.config/nvim/conf-plug/vim-plug.vim
source ~/.config/nvim/conf-plug/volar.vim

" La source
" https://smarttech101.com/organizing-neovim-configuration-files

highlight CursorLine term=NONE cterm=NONE ctermbg=236 ctermfg=NONE
hi CursorLineNr cterm=NONE ctermbg=236 ctermfg=7

" Autoload vim after save
autocmd! BufWritePost $MYVIMRC source %

" -- Colorscheme -- "
set background=dark
colorscheme solarized

let mapleader=","
" Quitter le mode insertion avec jj
inoremap jj <Esc>
" Quitter file saved
nnoremap ZZ :q<CR>
" Supprime les espaces (trailing) à la sauvegarde du fichier
autocmd BufWritePre * :%s/\s\+$//e

" -- Navigation -- "
" Move to the left window
nnoremap <leader>wl <C-W><C-H>
" Move to the right window
nnoremap <leader>wr <C-W><C-L>
" Move to the bottom window
nnoremap <leader>wb <C-W><C-J>
" Move to the top window
nnoremap <leader>wt <C-W><C-K>
" Move left window to right
nnoremap <leader>wtr <C-W>L
" Move right window to left
nnoremap <leader>wtl <C-W>H
" Move top window to bottom
nnoremap <leader>wtb <C-W>J
" Move bottom window to top
nnoremap <leader>wtt <C-W>K

" Augmenter la largeur de la fenêtre
nnoremap <leader>wf 40<C-W>>
" Augmenter la largeur de la fenêtre
nnoremap <leader>w> 10<C-W>>
" Réduire la largeur de la fenêtre
nnoremap <leader>w< 10<C-W><

" -- Recherche -- "
" Highlight le mot recherché
nnoremap <leader>ha :set hlsearch<cr>
" Enlever highlight le mot recherché
nnoremap <leader>hn :set nohlsearch<cr>

" -- Formattage -- #
" Saut de lignes avant et après les elements
nnoremap <leader>lp :.s/\[/[\r/ \| s/\]/\r]/ \| s/, /,\r/g<CR>
" Transforme une liste sur une ligne en multilignes
nnoremap <leader>lm :.s/, /,\r/g<CR>
" Change " par ' dans tout le fichier
nnoremap <leader>lg :%s/"/'/g<CR>
" Change " par ' sur la ligne
nnoremap <leader>ll :.s/"/'/g<CR>
" -- Terminal -- "
"  Sortir du mode terminal
tnoremap <Esc> <C-\><C-N>

" Ouvrir une fenêtre avec le terminal et entre en mode insert pour écrire dans
" le terminal
nnoremap <leader>tv :vsplit \| terminal<CR>i
nnoremap <leader>ts <C-W>L

" -- Launches -- "
"  Ouvrir Wezterm config in new tab
nnoremap <leader>lw :tabnew /mnt/c/Users/amett/.wezterm.lua<cr>
" Ouvrir Init.vim config in new tab
nnoremap <leader>lv :tabnew ~/.config/nvim/init.vim<cr>
" Ouvrir bash_alialses config in new tab
nnoremap <leader>lb :tabnew ~/bash_custom/.bash_aliases<cr>
nnoremap <leader>lf :tabnew ~/.config/nvim/general/settings.vim<cr>

"-- Plugins -- "
" Installer un plugin
nnoremap <leader>pi :PlugInstall<CR>
" Désinstaller un plugin
nnoremap <leader>pu :PlugClean<CR>



" -- Taboo -- "
" Renommer la tab actuelle conf|serve
nnoremap <leader>rts :TabooRename conf\|serve<CR>
nnoremap <leader>rtv :TabooRename vim<CR>

" nnoremap <leader><leader> <C-^>
