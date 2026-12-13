" ---- LSP para C com clangd (yegappan/lsp) ----
" Procura o clangd no PATH; no macOS cai para o clangd do Xcode CLT.
function! s:ClangdPath() abort
  let l:p = exepath('clangd')
  if empty(l:p) && has('mac')
    let l:p = trim(system('xcrun --find clangd 2>/dev/null'))
  endif
  return l:p
endfunction

autocmd User LspSetup call LspOptionsSet(#{
      \ autoComplete: v:true,
      \ omniComplete: v:true,
      \ showDiagWithVirtualText: v:true,
      \ diagVirtualTextAlign: 'after',
      \ highlightDiagInline: v:true,
      \ showSignature: v:true,
      \ completionMatcher: 'fuzzy',
      \ diagSignErrorText: 'E',
      \ diagSignWarningText: 'W',
      \ diagSignInfoText: 'I',
      \ diagSignHintText: 'H',
      \ })

let s:clangd = s:ClangdPath()
if !empty(s:clangd)
  autocmd User LspSetup call LspAddServer([#{
        \ name: 'clangd',
        \ filetype: ['c', 'cpp'],
        \ path: s:clangd,
        \ args: ['--background-index', '--clang-tidy', '--header-insertion=never'],
        \ }])
else
  autocmd FileType c ++once echohl WarningMsg | echom 'clangd nao encontrado: LSP desativado' | echohl None
endif

" Atalhos (so valem em buffers com LSP ativo)
function! s:LspKeys() abort
  nnoremap <buffer> gd :LspGotoDefinition<CR>
  nnoremap <buffer> gD :LspGotoDeclaration<CR>
  nnoremap <buffer> gr :LspShowReferences<CR>
  nnoremap <buffer> K  :LspHover<CR>
  nnoremap <buffer> gl :LspDiag current<CR>
  nnoremap <buffer> <leader>nd :LspDiag next<CR>
  nnoremap <buffer> <leader>pd :LspDiag prev<CR>
  nnoremap <buffer> <leader>da :LspDiag show<CR>
  nnoremap <buffer> <leader>rn :LspRename<CR>
  nnoremap <buffer> <leader>ca :LspCodeAction<CR>
  nnoremap <buffer> <leader>lf :LspFormat<CR>
  nnoremap <buffer> <leader>hs :LspSwitchSourceHeader<CR>
  " Completar manualmente: Ctrl+Espaco (no terminal chega como Ctrl+@)
  inoremap <buffer> <C-Space> <C-x><C-o>
  inoremap <buffer> <C-@> <C-x><C-o>
endfunction
autocmd User LspAttached call s:LspKeys()
