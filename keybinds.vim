" ---- Atalhos (leader = espaco) ----
let mapleader = ' '
let maplocalleader = ' '

nnoremap <leader>cd :Ex<CR>
nnoremap <leader>h :nohlsearch<CR>

" Mover linhas selecionadas
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" Manter o cursor centralizado
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
nnoremap n nzzzv
nnoremap N Nzzzv

" Navegar entre janelas
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Buffers
nnoremap <leader>bn :bnext<CR>
nnoremap <leader>bp :bprevious<CR>
nnoremap <leader>bd :bdelete<CR>

" Quickfix (erros de compilacao do :make)
nnoremap <leader>qo :copen<CR>
nnoremap <leader>qc :cclose<CR>
nnoremap ]q :cnext<CR>
nnoremap [q :cprevious<CR>
