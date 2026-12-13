" ---- fzf ----
let g:fzf_layout = { 'window': { 'width': 0.9, 'height': 0.8 } }

nnoremap <leader>ff :Files<CR>
nnoremap <leader>fo :History<CR>
nnoremap <leader>fb :Buffers<CR>
nnoremap <leader>fh :Helptags<CR>
nnoremap <leader>fs :Rg <C-r><C-w><CR>
nnoremap <leader>fg :Rg<Space>
nnoremap <leader>fc :Rg <C-r>=expand('%:t:r')<CR><CR>
nnoremap <leader>fi :Files ~/.vim<CR>

