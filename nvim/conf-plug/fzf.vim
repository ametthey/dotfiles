" -- Fuzzy Finder --
let $FZF_DEFAULT_OPTS = "--bind alt-a:abort"

nnoremap <leader>ff :Files<CR>
nnoremap <leader>fb :Buffers<CR>
nnoremap <leader>f :GFiles<CR>
nnoremap <leader>fa :Ag<CR>
nnoremap <leader>fr :Rg<CR>

let g:fzf_action = {
 \ 'alt-t': 'tab split',
 \ 'alt-s': 'split',
 \ 'alt-v': 'vsplit' }

let g:fzf_layout = { 'window': { 'width': 0.7, 'height': 0.7 } }

let g:fzf_colors =
\ { 'fg':      ['fg', 'Normal'],
  \ 'bg':      ['bg', 'Normal'],
  \ 'query':   ['fg', 'Normal'],
  \ 'hl':      ['fg', 'Comment'],
  \ 'fg+':     ['fg', 'CursorLine', 'CursorColumn', 'Normal'],
  \ 'bg+':     ['bg', 'CursorLine', 'CursorColumn'],
  \ 'hl+':     ['fg', 'Statement'],
  \ 'info':    ['fg', 'PreProc'],
  \ 'border':  ['fg', 'Ignore'],
  \ 'prompt':  ['fg', 'Conditional'],
  \ 'pointer': ['fg', 'Exception'],
  \ 'marker':  ['fg', 'Keyword'],
  \ 'spinner': ['fg', 'Label'],
  \ 'header':  ['fg', 'Comment'] }
