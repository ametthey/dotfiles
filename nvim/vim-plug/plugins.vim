call plug#begin()
" Surround technique
Plug 'tpope/vim-surround'
" Better comment
Plug 'tomtom/tcomment_vim'
" Status line style
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
" Multiple cursors
Plug 'terryma/vim-multiple-cursors'
" Tab rename
Plug 'gcmt/taboo.vim'
" Emmet
Plug 'mattn/emmet-vim'
" Vim autoclosing brackets
Plug 'itmammoth/doorboy.vim'
" Explorer
Plug 'stevearc/oil.nvim'
" Icor for Explorer
Plug 'nvim-tree/nvim-web-devicons'
" Display indent line
Plug 'Yggdroot/indentLine'
" Command line fuzzy finder
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
" Color Theme
Plug 'ishan9299/nvim-solarized-lua'
" Manage multiple term windows
Plug 'akinsho/toggleterm.nvim', {'tag' : '*'}
" keymapping helper
" Plug 'mrjones2014/legendary.nvim'
" LSP
Plug 'neovim/nvim-lspconfig'
" Mason lsp installer
Plug 'mason-org/mason.nvim'
call plug#end()
