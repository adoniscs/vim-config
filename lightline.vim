" ---- Barra de status ----
let g:lightline = {
      \ 'colorscheme': 'tokyonight',
      \ 'active': {
      \   'left':  [ ['mode', 'paste'], ['gitroot', 'readonly', 'filename', 'modified'] ],
      \   'right': [ ['lineinfo'], ['percent'], ['filetype'] ]
      \ },
      \ 'component': { 'gitroot': '%{fnamemodify(getcwd(), ":t")}' },
      \ }
