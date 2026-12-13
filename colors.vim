" ---- Tema Tokyonight ----
" Truecolor (24-bit) em terminais que suportam (Ghostty, iTerm2...).
" No Terminal.app usamos 256 cores para nao ficar com cores erradas.
if has('termguicolors') && $TERM_PROGRAM !=# 'Apple_Terminal'
  set termguicolors
  " Ajuda o Vim a enviar truecolor corretamente dentro de tmux/ssh
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
endif

set background=dark
let g:tokyonight_style = 'night'          " 'night' ou 'storm'
let g:tokyonight_enable_italic = 1
silent! colorscheme tokyonight
