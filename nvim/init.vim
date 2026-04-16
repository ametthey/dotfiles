" Plugins
call plug#begin()

Plug 'tpope/vim-surround'
Plug 'tomtom/tcomment_vim'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'terryma/vim-multiple-cursors'
Plug 'gcmt/taboo.vim'

" Theme
Plug 'lifepillar/vim-solarized8'

" Explorer
Plug 'stevearc/oil.nvim'
Plug 'nvim-tree/nvim-web-devicons'
Plug 'Yggdroot/indentLine'

" Command line fuzzy finder
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" Markdown preview
Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && npx --yes yarn install' }

Plug 'posva/vim-vue'

" Collection of configuration for language server config
" Plug 'neovim/nvim-lspconfig'

" Plugin for completion
" Plug 'hrsh7th/nvim-cmp'

call plug#end()

"-----------------------------------------------"

syntax enable

set nowrap
set number " Affiche les numéros de lignes
set relativenumber
set numberwidth=2
set cursorline " Surligne la ligne courante

set cmdheight=1 " hauteur de la commande

" Window en split s'ouvre toujours à droite
set splitright
set splitbelow " les fenêtre horizontales vont en bas

set expandtab
set shiftwidth=2
set softtabstop=2
set tabstop=2

set smartindent
set autoindent

" How to prevent Neovim from creating a backup while overwriting a fileI
set nobackup
set nowritebackup

" Augmenter le temps donner pour completer un raccourci
set timeoutlen=500
set updatetime=300

" Copy paste clipboard
set clipboard=unnamedplus

set spell!

" Autoload vim after save
autocmd! BufWritePost $MYVIMRC source %

" Window title
let &titlestring = expand('%:~') . ' — nvim'
autocmd FileType man let &titlestring = expand('%:t') . ' — nvim'
set title

" ?
set termguicolors

" set list listchars+=eol:↴,tab:>·,trail:-,extends:>,precedes:<,space:␣

" --- Airline ---
let g:airline_theme='solarized'
let g:airline_solarized_bg='dark'
let g:airline_powerline_fonts = 1
let g:airline#extensions#branch#enabled = 1
let g:airline#extensions#tabline#enabled = 1

" -- Colorscheme -- "
" set background=dark
colorscheme solarized8_flat

let mapleader=","
" Quitter le mode insertion avec jj
inoremap jj <Esc>
" Quitter file saved
nnoremap ZZ :q<CR>
" Sauvegarder et nettoyer le ficher
autocmd BufWritePre * %s/\s\+$//e

" -- Navigation -- "
" Move to the left window
nnoremap <leader>wl <C-W><C-H>
" Move to the right window
nnoremap <leader>wr <C-W><C-L>
" Move to the bottom window
nnoremap <leader>wb <C-W><C-J>
" Move to the top window
nnoremap <leader>wt <C-W><C-K>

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
" Renommer la tab actuelle conf|serve
nnoremap <leader>rts :TabooRename conf\|serve<CR>
nnoremap <leader>rtv :TabooRename vim<CR>

" -- Launches -- "
"  Ouvrir Wezterm config in new tab
nnoremap <leader>lw :tabnew ~/amett/.wezterm.lua<cr>
" Ouvrir Init.vim config in new tab
nnoremap <leader>lv :tabnew ~/.config/nvim/init.vim<cr>
" Ouvrir bash_alialses config in new tab
nnoremap <leader>lb :tabnew ~/bash_custom/.bash_aliases<cr>

"-- Plugins -- "
" Installer un plugin
nnoremap <leader>pi :PlugInstall<CR>
" Désinstaller un plugin
nnoremap <leader>pu :PlugClean<CR>

" -- Fuzzy Finder --
nnoremap <leader>f :GFiles<CR>
nnoremap <leader>fa :Ag<CR>
nnoremap <leader>fr :Rg<CR>

let g:fzf_layout = { 'window': { 'width': 0.7, 'height': 0.7 } }

let g:fzf_action = {
 \ 'alt-a': 'silent exec "!echo"',
 \ 'alt-t': 'tab split',
 \ 'alt-s': 'split',
 \ 'alt-v': 'vsplit' }

" -- Oil -- "
lua require('oil').setup()
nnoremap - :Oil<cr>

" -- Taboo -- "
let g:indentLine_char_list = ['|', '¦', '┆', '┊']
" none X terminal
let g:indentLine_color_tty_light = 7 " (default: 4)
let g:indentLine_color_dark = 1 " (default: 2)


nnoremap <leader><leader> <C-^>
