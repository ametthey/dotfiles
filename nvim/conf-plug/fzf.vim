" -- Fuzzy Finder --
let $FZF_DEFAULT_OPTS = "--bind alt-a:abort"

nnoremap <leader>f :Files<CR>
nnoremap <leader>fa :Ag<CR>
nnoremap <leader>fr :Rg<CR>

let g:fzf_layout = { 'window': { 'width': 0.7, 'height': 0.7 } }

let g:fzf_action = {
 \ 'alt-t': 'tab split',
 \ 'alt-s': 'split',
 \ 'alt-v': 'vsplit' }
