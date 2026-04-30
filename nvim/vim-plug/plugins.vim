" Plugins
call plug#begin()

Plug 'tpope/vim-surround'
Plug 'tomtom/tcomment_vim'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'terryma/vim-multiple-cursors'
Plug 'gcmt/taboo.vim'
Plug 'mattn/emmet-vim'
Plug 'itmammoth/doorboy.vim'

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

" Use release branch (recommended)
Plug 'neoclide/coc.nvim', {'branch': 'release'}

Plug 'ericbn/vim-solarized'

call plug#end()
