" --- Airline ---
let g:airline_theme='solarized'
let g:airline_solarized_bg='dark'
let g:airline_powerline_fonts = 1
" let g:airline#extensions#branch#enabled = 0
let g:airline#extensions#tabline#enabled = 1
" let g:airline#extensions#tabline#show_buffers = 0
let g:airline#extensions#tabline#tab_nr_type = 1
let g:airline#extensions#tabline#show_tab_nr = 1

" Masquer l'encodage et le format de fichier
let g:airline#parts#ffenc#skip_expected_encoding = 1
let g:airline_section_y = ''

" Active tab stands out with blue background (solarized blue)
" autocmd VimEnter,ColorScheme * hi airline_tabsel gui=bold guifg=#073642 guibg=#268bd2 cterm=bold ctermfg=0 ctermbg=33
" Cacher le nombre de mots dans Airline en désactivant la section Z de Airline
let g:airline_section_z = ''
