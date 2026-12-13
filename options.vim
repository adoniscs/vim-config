" ---- Opcoes basicas ----
set nocompatible
filetype plugin indent on
syntax on

set number relativenumber
set cursorline
set scrolloff=8
set signcolumn=yes
set updatetime=300
set mouse=a
set encoding=utf-8

set tabstop=4 shiftwidth=4 softtabstop=4 expandtab
set smartindent autoindent

set ignorecase smartcase incsearch hlsearch
set splitright splitbelow
set hidden
set wildmenu wildmode=longest:full,full
set laststatus=2 noshowmode
set backspace=indent,eol,start
set clipboard=unnamed,unnamedplus

" Undo persistente (fica em ~/.vim/undodir, fora do git)
set undofile
let &undodir = g:vimdir . '/undodir'
if !isdirectory(&undodir) | call mkdir(&undodir, 'p') | endif
set noswapfile nobackup

" netrw (explorador de arquivos)
let g:netrw_banner = 0
let g:netrw_liststyle = 3
