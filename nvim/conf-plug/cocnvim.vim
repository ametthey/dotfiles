" Configuration
" https://github.com/neoclide/coc.nvim/wiki/Completion-with-sources
" https://github.com/neoclide/coc.nvim?tab=readme-ov-file

let g:loaded_perl_provider = 0

" Use <cr> to confirm completion
inoremap <expr> <cr> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"

" Use <Tab> and <S-Tab> to navigate the completion list:
inoremap <expr> <Tab> coc#pum#visible() ? coc#pum#next(1) : "\<Tab>"
inoremap <expr> <S-Tab> coc#pum#visible() ? coc#pum#prev(1) : "\<S-Tab>"

