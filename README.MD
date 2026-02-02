# 🚀 Vim "Clean IDE" - Guia Mestre
**Foco:** Java & Spring Boot | **Tecla Leader:** SPACE

## 🟢 1. Executar & Terminal (Spring/Java)
| Atalho | Ação | Descrição |
| :--- | :--- | :--- |
| **`Space + r`** | **Run** | Detecta se é Spring ou Java Simples e roda no rodapé. |
| **`Space + t`** | **Toggle** | Minimiza/Restaura o terminal sem parar o servidor. |
| **`Space + q`** | **Kill** | Mata o processo e fecha o terminal forçado. |
| **`Space + j`** | **Foco Terminal** | Desce o cursor para o painel de execução. |
| **`Space + k`** | **Foco Código** | Sobe o cursor de volta para o código. |

## 🧠 2. Inteligência & Coding (IntelliJ Style)
| Atalho | Ação | Descrição |
| :--- | :--- | :--- |
| **`Space + a`** | **Quick Fix** | (O "Alt+Enter") Corrige imports, cria métodos, etc. |
| **`Space + rn`** | **Rename** | Renomeia variável/método no projeto todo. |
| **`gd`** | **Definition** | Vai para a origem da classe/método (Go to Definition). |
| **`gr`** | **References** | Lista onde a classe/método está sendo usada. |
| **`K`** | **Docs** | (Shift+k) Mostra a documentação/Javadoc flutuante. |
| **`[g`** / **`]g`** | **Erros** | Pula para o erro anterior ou próximo. |
| **`gcc`** | **Comentar** | Comenta a linha atual. |
| **`gc`** (visual) | **Bloco** | Comenta o bloco selecionado. |
| **`psvm` + Tab** | **Snippet** | Cria `public static void main...` |
| **`sout` + Tab** | **Snippet** | Cria `System.out.println...` |

## 📂 3. Navegação de Arquivos
| Atalho | Ação | Descrição |
| :--- | :--- | :--- |
| **`Space + p`** | **Buscar Arq.** | (FZF) Digita o nome e abre o arquivo na hora. |
| **`Space + g`** | **Buscar Texto** | Pesquisa uma palavra dentro dos arquivos. |
| **`Space + e`** | **Toggle Tree** | Abre/Fecha a barra lateral (NERDTree). |
| **`Space + f`** | **Find Tree** | Foca na árvore e revela o arquivo atual. |
| **`Space + o`** | **Outline** | (Tagbar) Mostra lista de métodos da classe na direita. |
| **`Ctrl + o`** | **Voltar** | Volta para o local anterior (Back). |

## 📑 4. Janelas & Abas
| Atalho | Ação | Descrição |
| :--- | :--- | :--- |
| **`Space + .`** | **Próximo** | Próximo arquivo aberto (Buffer Next). |
| **`Space + ,`** | **Anterior** | Arquivo anterior (Buffer Prev). |
| **`Space + x`** | **Fechar** | Fecha o arquivo da memória (Buffer Delete). |
| **`Space + w`** | **Salvar** | Salva o arquivo atual (`:w`). |

## ⚡ 5. Edição Vim (Nativo)
| Atalho | Ação | Descrição |
| :--- | :--- | :--- |
| **`u`** / **`Ctrl+r`**| **Undo/Redo** | Desfazer e Refazer. |
| **`ci"`** | **Mudar "..."** | Apaga texto dentro das aspas e entra em insert. |
| **`ci(`** | **Mudar (...)** | Apaga texto dentro dos parênteses e entra em insert. |
| **`%`** | **Par** | Pula do `{` para o `}` correspondente. |
| **`dd`** / **`dw`** | **Apagar** | Apaga Linha (`dd`) ou Palavra (`dw`). |
| **`gg`** / **`G`** | **Topo/Fim** | Vai para o início ou fim do arquivo. |
