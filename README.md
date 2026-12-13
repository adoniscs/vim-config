# vim-config

![Vim](https://img.shields.io/badge/Vim-9.1+-019733?logo=vim&logoColor=white)
![C](https://img.shields.io/badge/C-clangd-A8B9CC?logo=c&logoColor=white)
![macOS](https://img.shields.io/badge/macOS-supported-000000?logo=apple&logoColor=white)
![Oracle Linux](https://img.shields.io/badge/Oracle%20Linux-10-F80000?logo=oracle&logoColor=white)

Minha configuração do **Vim 9** para programar em **C**. Ela tem LSP (clangd), busca com fzf, tema Tokyonight e atalhos para compilar e rodar.
Baseada no tutorial [tonybtw.com/tutorial/vim](https://tonybtw.com/tutorial/vim/), trocando o `rust-analyzer` pelo `clangd`.

Uso a mesma configuração no **MacBook** e numa **VM ARM da Oracle Cloud** (Oracle Linux 10).

## O que tem aqui

| Recurso | Plugin / ferramenta |
| --- | --- |
| LSP (autocomplete, erros, ir para definição, renomear, formatar) | [yegappan/lsp](https://github.com/yegappan/lsp) + `clangd` |
| Busca de arquivos e texto | [fzf](https://github.com/junegunn/fzf) + [fzf.vim](https://github.com/junegunn/fzf.vim) + `fd` + `ripgrep` |
| Tema | [tokyonight-vim](https://github.com/ghifarit53/tokyonight-vim) (truecolor; 256 cores no Terminal.app) |
| Barra de status | [lightline.vim](https://github.com/itchyny/lightline.vim) |
| Compilar e rodar C | `:make` + quickfix |
| Gerenciador de plugins | Função própria de ~20 linhas (`git clone` em `plugged/`) |

## Estrutura

```
~/.vim
├── vimrc            # ponto de entrada (carrega os outros)
├── options.vim      # opções gerais, undo persistente
├── keybinds.vim     # leader = espaço
├── plugins.vim      # lista de plugins + :PlugUpdate
├── colors.vim       # Tokyonight
├── fzf.vim          # atalhos de busca
├── lightline.vim    # barra de status
├── lsp.vim          # servidores LSP e atalhos
├── c.vim            # compilar / rodar C
└── compile_flags.txt.exemplo
```

```mermaid
flowchart LR
    V[vimrc] --> O[options] --> K[keybinds] --> P[plugins] --> C[colors]
    C --> F[fzf] --> L[lightline] --> S[lsp] --> CC[c.vim]
    P -. git clone .-> G[(plugged/)]
    S -. LspSetup .-> D[clangd]
```

## Instalação rápida

```bash
# macOS
brew install vim fzf fd ripgrep git && xcode-select --install

# Oracle Linux 10
sudo dnf install -y oracle-epel-release-el10
sudo dnf install -y vim-enhanced clang-tools-extra gcc fzf fd-find ripgrep git

# nos dois
mv ~/.vimrc ~/.vimrc.bak 2>/dev/null
git clone https://github.com/SEU_USUARIO/vim-config.git ~/.vim
echo "export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'" >> ~/.zshrc   # ou ~/.bashrc
vim    # na primeira vez baixa os plugins
```

Requer **Vim 9.0 ou superior** (`vim --version | head -1`).

## Atalhos principais

Leader = <kbd>Espaço</kbd>

| Atalho | Ação |
| --- | --- |
| <kbd>Espaço</kbd> <kbd>f</kbd> <kbd>f</kbd> | Buscar arquivos |
| <kbd>Espaço</kbd> <kbd>f</kbd> <kbd>g</kbd> | Buscar texto no projeto |
| <kbd>Espaço</kbd> <kbd>f</kbd> <kbd>b</kbd> | Buffers abertos |
| <kbd>g</kbd> <kbd>d</kbd> / <kbd>g</kbd> <kbd>r</kbd> | Ir para definição / referências |
| <kbd>K</kbd> | Documentação do símbolo |
| <kbd>Espaço</kbd> <kbd>n</kbd> <kbd>d</kbd> / <kbd>p</kbd> <kbd>d</kbd> | Próximo / anterior erro |
| <kbd>Espaço</kbd> <kbd>r</kbd> <kbd>n</kbd> | Renomear símbolo |
| <kbd>Espaço</kbd> <kbd>c</kbd> <kbd>a</kbd> | Code action |
| <kbd>Espaço</kbd> <kbd>l</kbd> <kbd>f</kbd> | Formatar arquivo |
| <kbd>Espaço</kbd> <kbd>c</kbd> <kbd>c</kbd> | Compilar o arquivo C |
| <kbd>Espaço</kbd> <kbd>c</kbd> <kbd>r</kbd> | Compilar e executar |
| <kbd>]</kbd> <kbd>q</kbd> / <kbd>[</kbd> <kbd>q</kbd> | Próximo / anterior erro de compilação |
| <kbd>Espaço</kbd> <kbd>c</kbd> <kbd>d</kbd> | Explorador de arquivos |

## Projetos em C

Copie as flags para a raiz do projeto. Assim o clangd avisa o mesmo que o compilador:

```bash
cp ~/.vim/compile_flags.txt.exemplo meu-projeto/compile_flags.txt
```

## Outras linguagens

Para adicionar uma linguagem, instale o servidor LSP e acrescente um bloco no fim de `lsp.vim`:

```vim
if executable('typescript-language-server')
  autocmd User LspSetup call LspAddServer([#{
        \ name: 'tsserver',
        \ filetype: ['javascript', 'javascriptreact', 'typescript', 'typescriptreact'],
        \ path: exepath('typescript-language-server'),
        \ args: ['--stdio'],
        \ }])
endif
```

O `if executable(...)` faz o Vim ignorar o bloco nas máquinas que não têm o servidor instalado.

## Créditos

- Tutorial original: [Tony, btw: Vim](https://tonybtw.com/tutorial/vim/)
- Plugins: ghifarit53, junegunn, itchyny, yegappan
