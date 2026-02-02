syntax enable
set number
set relativenumber
set mouse=a
set encoding=utf-8
set cursorline
set tabstop=4
set shiftwidth=4
set expandtab
set smartindent
set noswapfile
set nobackup
set nowritebackup
set termguicolors
set background=dark

" Define a tecla Leader como ESPAÇO
let mapleader=" "

" =========================
" PLUGINS
" =========================
call plug#begin('~/.vim/plugged')
" --- ESTÉTICA ---
Plug 'morhetz/gruvbox'
Plug 'dracula/vim', { 'as': 'dracula' }
Plug 'ryanoasis/vim-devicons'            " Ícones
Plug 'vim-airline/vim-airline'           " Barra de Status
Plug 'vim-airline/vim-airline-themes'
Plug 'Yggdroot/indentLine'               " Linhas guia de indentação

" --- FUNCIONALIDADE ---
Plug 'uiiaoo/java-syntax.vim'            " Java Syntax
Plug 'neoclide/coc.nvim', {'branch': 'release'} " Cérebro (Autocomplete/LSP)
Plug 'preservim/nerdtree'                " Árvore de arquivos (Esquerda)
Plug 'preservim/tagbar'                  " Estrutura da Classe (Direita) - NOVO
Plug 'jiangmiao/auto-pairs'              " Fecha parênteses auto
Plug 'voldikss/vim-floaterm'             " Terminal
Plug 'tpope/vim-commentary'              " Comentar rápido (gc)
Plug 'airblade/vim-gitgutter'            " Git na margem
Plug 'honza/vim-snippets'                " Snippets (psvm, sout) - NOVO

" --- BUSCA RÁPIDA (FZF) ---
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
call plug#end()

" =========================
" JAVA & COC CONFIG
" =========================
let java_highlight_functions = 1
let java_highlight_all = 1
let java_highlight_java_lang_ids = 1
let java_highlight_debug = 1
let java_space_errors = 1
let java_comment_strings = 1

" Navegação no Autocomplete
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"
function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction
inoremap <silent><expr> <c-space> coc#refresh()

" =========================
" AIRLINE & VISUAL
" =========================
let g:airline_powerline_fonts = 1
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#formatter = 'unique_tail'
let g:airline_theme='powerlineish'
let g:indentLine_char = '│'
let g:indentLine_color_term = 239

" =========================
" FLOATERM CONFIG
" =========================
let g:floaterm_title = 'Terminal'

" =========================
" ATALHOS GERAIS
" =========================
" Salvar
nnoremap <leader>w :w<CR>
nnoremap <leader>s :w<CR>
" Limpar busca
nnoremap <leader>h :nohlsearch<CR>

" --- AÇÕES DO CÓDIGO (Igual IntelliJ) ---
" Space + a = Quick Fix (Corrigir imports, criar métodos)
nmap <leader>a  <Plug>(coc-codeaction-selected)
xmap <leader>a  <Plug>(coc-codeaction-selected)

" Space + rn = Renomear variável/método em tudo
nmap <leader>rn <Plug>(coc-rename)

" Space + gd = Go to Definition (Ir para onde foi criado)
nmap <silent> gd <Plug>(coc-definition)

" --- ARQUIVOS E NAVEGAÇÃO ---
" NERDTree (Arquivos na Esquerda)
nnoremap <leader>e :NERDTreeToggle<CR>
nnoremap <leader>f :NERDTreeFocus<CR>

" Tagbar (Estrutura da Classe na Direita) - NOVO
nnoremap <leader>o :TagbarToggle<CR>

" FZF (Busca Rápida - Space + p)
nnoremap <leader>p :Files<CR>
" Buscar texto (Space + g)
nnoremap <leader>g :Rg<CR>

" Navegar entre Abas (Buffers)
nnoremap <leader>. :bnext<CR>
nnoremap <leader>, :bprev<CR>
nnoremap <leader>x :bdelete<CR>

" Navegar entre Janelas (Split)
nnoremap <leader>j <C-w>j
nnoremap <leader>k <C-w>k

" --- TERMINAL (Toggle / Minimizar) ---
" Space + t = Esconde ou Mostra o terminal
nnoremap <leader>t :FloatermToggle<CR>
tnoremap <leader>t <C-\><C-n>:FloatermToggle<CR>
" Space + q = Mata o terminal
nnoremap <leader>q :FloatermKill<CR>
tnoremap <leader>q <C-\><C-n>:FloatermKill<CR>

" =========================
" COMPILAR E RODAR (Space + r)
" =========================
nnoremap <leader>r :call CompileAndRun()<CR>

func! CompileAndRun()
  exec "w"
  let fileName = expand('%')
  let fileBase = expand('%:r')
  let rootDir = getcwd()

  " --- MODO SPRING BOOT ---
  if &filetype == 'java' && (filereadable(rootDir . "/mvnw") || filereadable(rootDir . "/pom.xml") || filereadable(rootDir . "/gradlew"))
    
    if filereadable(rootDir . "/mvnw")
      let cmd = "./mvnw spring-boot:run"
    elseif filereadable(rootDir . "/pom.xml")
      let cmd = "mvn spring-boot:run"
    else
      let cmd = "./gradlew bootRun"
    endif

    " Abre em baixo (Split), altura 10, minimizável
    exec "FloatermNew --wintype=split --position=bottom --height=10 --autoclose=0 --title=SpringBoot zsh -c \"" . cmd . "\""
    echo "🚀 Spring Boot iniciando... (Space + t para minimizar)"

  " --- MODO JAVA SIMPLES ---
  elseif &filetype == 'java'
    let cmd = "javac *.java && java " . fileBase
    exec "FloatermNew --wintype=split --position=bottom --height=10 --autoclose=0 --title=JavaRun zsh -c \"" . cmd . "\""
  
  elseif &filetype == 'c'
    let cmd = "gcc *.c -o " . fileBase . " && ./" . fileBase
    exec "FloatermNew --wintype=split --position=bottom --height=10 --autoclose=0 --title=CRun zsh -c \"" . cmd . "\""
  
  else
    echo "Tipo de arquivo não configurado para execução"
  endif
endfunc

" =========================
" APARÊNCIA FINAL
" =========================
let g:WebDevIconsUnicodeDecorateTree = 1
colorscheme dracula

if &term =~ '^xterm' || &term =~ '^screen' || &term =~ '^tmux' || &term =~ '^rxvt'
    let &t_SI = "\<Esc>[6 q"
    let &t_SR = "\<Esc>[4 q"
    let &t_EI = "\<Esc>[2 q"
endif