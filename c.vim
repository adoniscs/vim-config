" ---- Extras para C ----
" Compilar/rodar o arquivo atual com o compilador do sistema (cc = clang no Mac, gcc no Linux)
augroup c_extras
  autocmd!
  autocmd FileType c setlocal tabstop=4 shiftwidth=4 expandtab cindent
  autocmd FileType c setlocal makeprg=cc\ -std=c11\ -Wall\ -Wextra\ -pedantic\ -g\ %\ -o\ %:r
  " Abre o quickfix sozinho se o :make tiver erros
  autocmd QuickFixCmdPost make cwindow
augroup END

" <leader>cc compila | <leader>cr compila e roda | <leader>ct roda num terminal dentro do Vim
nnoremap <leader>cc :w<CR>:make<CR>
nnoremap <leader>cr :w<CR>:make<CR>:!./%:r<CR>
nnoremap <leader>ct :w<CR>:make<CR>:terminal ./%:r<CR>
