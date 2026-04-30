syntax on
set number                                  " NUMÉROS DE LIGNES ABSOLUS
set norelativenumber                        " AFFICHE LES NUMÉROS DE LIGNES ABSOLUS (PAS RELATIFS)
set numberwidth=2                           " LARGEUR MINIMALE DE LA COLONNE DES NUMEROS
set cursorline                              " SURLIGNE LA LIGNE COURANTE
set cmdheight=2                             " BARRE DE COMMANDE DE 2 LIGNES
set splitright                              " VSPLIT OUVRE TOUJOURS À DROITE
set splitbelow                              " SPLIT HORIZONTAL OUVRE EN BAS
set expandtab                               " TAB INSÈRE DES ESPACES
set shiftwidth=2                            " INDENTATION AVEC >> ET <<
set softtabstop=2                           " VALEUR DU TAB EN MODE INSERTION
set tabstop=2                               " LARGEUR VISUELLE D'UN CARACTÈRE TAB
set smartindent                             " INDENTATION AUTO
set autoindent                              " INDENTATION AUTO
set nobackup                                " PAS DE FICHIER SAUVEGARDE TEMPORAIRE
set nowritebackup                           " PAS DE BACKUP PENDANT L'ÉCRITURE
set timeoutlen=500                          " DÉLAI (MS) POUR COMPLÉTER UN RACCOURCI
set updatetime=300                          " DÉLAI (MS) AVANT ÉCRITURE DU SWAP
set clipboard=unnamedplus                   " PRESSE-PAPIER PARTAGÉ AVEC LE SYSTÈME
set termguicolors                           " COULEURS RGB VRAIES DANS LE TERMINAL
" set nocompatible filetype plugin on
" set listchars=trail:-
" set listchars=trail:•,tab:→\ ,eol:¶
" set nowrap


" source $VIMRC on vim enter
augroup vimrc_enter
  autocmd!
  autocmd VimEnter * source $MYVIMRC
augroup END

" Autoload vim after save
augroup vimrc_reload
  autocmd!
  autocmd BufWritePost $MYVIMRC source %
augroup END

" Supprime les espaces (trailing) à la sauvegarde du fichier
augroup vimrc_remove_trailing
  autocmd!
  autocmd BufWritePre * :%s/\s\+$//e
augroup END
