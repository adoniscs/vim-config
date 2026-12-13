" ---- Gerenciador minimo (igual a ideia do tutorial) ----
" Clona com git em ~/.vim/plugged na primeira vez e adiciona ao runtimepath.
let s:plugdir = g:vimdir . '/plugged'
let s:plugins = [
      \ 'ghifarit53/tokyonight-vim',
      \ 'junegunn/fzf',
      \ 'junegunn/fzf.vim',
      \ 'itchyny/lightline.vim',
      \ 'yegappan/lsp',
      \ ]

function! s:Plug(repo) abort
  let l:path = s:plugdir . '/' . split(a:repo, '/')[-1]
  if !isdirectory(l:path)
    call mkdir(s:plugdir, 'p')
    echo 'Instalando ' . a:repo . '...'
    call system('git clone --depth=1 https://github.com/' . a:repo . ' ' . shellescape(l:path))
    if v:shell_error | echoerr 'Falha ao clonar ' . a:repo | return | endif
  endif
  execute 'set runtimepath+=' . fnameescape(l:path)
endfunction

for s:p in s:plugins
  call s:Plug(s:p)
endfor

" :PlugUpdate  -> git pull em todos os plugins
function! s:PlugUpdate() abort
  for l:p in s:plugins
    let l:path = s:plugdir . '/' . split(l:p, '/')[-1]
    echo l:p . ': ' . trim(system('git -C ' . shellescape(l:path) . ' pull --ff-only'))
  endfor
endfunction
command! PlugUpdate call s:PlugUpdate()
