" ~/.vim/vimrc  -  ponto de entrada (Vim 9+ le este arquivo sozinho)
" Baseado em https://tonybtw.com/tutorial/vim/ , adaptado para C (clangd)

let g:vimdir = expand('~/.vim')

execute 'source ' . g:vimdir . '/options.vim'
execute 'source ' . g:vimdir . '/keybinds.vim'
execute 'source ' . g:vimdir . '/plugins.vim'
execute 'source ' . g:vimdir . '/colors.vim'
execute 'source ' . g:vimdir . '/fzf.vim'
execute 'source ' . g:vimdir . '/lightline.vim'
execute 'source ' . g:vimdir . '/lsp.vim'
execute 'source ' . g:vimdir . '/c.vim'
