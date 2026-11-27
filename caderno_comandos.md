# Caderno de comandos

Anotações dos comandos que pratiquei durante meus estudos de Linux para NOC/SOC. Cada saída foi obtida na minha própria máquina (Pop!_OS).

## Navegação

### `pwd`
- **Para que serve:** Mostra o caminho até onde está no momento.
- **Exemplo que rodei:** `pwd`
- **Resultado obtido:**
  ```text
  /home/lucasmnunes
  ```
- **Observações / pegadinhas:** Antes de rodar um comando que apaga ou altera arquivos, confirme com `pwd` onde você está.

### `ls`
- **Para que serve:** Lista o conteúdo do diretório.
- **Exemplo que rodei:** `ls` (dentro da pasta de estudos)
- **Resultado obtido:**
  ```text
  caderno_comandos.md
  diario.md
  glossario.md
  ```
- **Observações / pegadinhas:** O `ls` sozinho não mostra arquivos ocultos, ou seja, os que começam com `.`.

### `ls -la`
- **Para que serve:** Lista o conteúdo do diretório incluindo arquivos ocultos de forma longa.
- **Exemplo que rodei:** `ls -la`
- **Resultado obtido:**
  ```text
  -rw-r--r--  1 lucasmnunes lucasmnunes      3771 mar 31  2024 .bashrc
  -rw-r--r--  1 lucasmnunes lucasmnunes       807 mar 31  2024 .profile
  ```
- **Observações / pegadinhas:** As colunas são: permissões, número de links, dono, grupo, tamanho em bytes, data de modificação e nome. A leitura das permissões está explicada em `ls -l`, mais abaixo.

### `cd`
- **Para que serve:** Muda de diretório, entra no diretório.
- **Exemplo que rodei:** `cd 'Área de trabalho'/`
- **Resultado obtido:** `lucasmnunes@pop-os:~/Área de trabalho$`
- **Observações / pegadinhas:** Quando é digitado o comando cd sozinho, leva ao diretório pessoal do usuário.

### `cd ..`
- **Para que serve:** Sai do diretório atual e vai para o diretório pai.
- **Exemplo que rodei:** `cd ..`
- **Resultado obtido:**
  ```text
  lucasmnunes@pop-os:~$ cd ..
  lucasmnunes@pop-os:/home$
  ```
- **Observações / pegadinhas:** Isso não quer dizer voltar um diretório.

### `cd -`
- **Para que serve:** Vai para o diretório que você estava anteriormente.
- **Exemplo que rodei:** `cd -`
- **Resultado obtido:**
  ```text
  lucasmnunes@pop-os:/etc$ cd /lib
  lucasmnunes@pop-os:/lib$ cd -
  /etc
  lucasmnunes@pop-os:/etc$
  ```
- **Observações / pegadinhas:** É esse comando que "volta" para onde você estava, não o `cd ..`.

### `cd ~`
- **Para que serve:** Leva ao diretório pessoal do usuário.
- **Exemplo que rodei:** `cd ~`
- **Resultado obtido:**
  ```text
  lucasmnunes@pop-os:/etc$ cd ~
  lucasmnunes@pop-os:~$
  ```
- **Observações / pegadinhas:** O `~` é um atalho para `/home/lucasmnunes`. Ele dá o mesmo resultado que o `cd` sozinho.

## Exibir e ler

### `echo`
- **Para que serve:** Exibe textos, mensagens ou valores de variáveis diretamente no terminal.
- **Exemplo que rodei:** `echo ~`
- **Resultado obtido:**
  ```text
  /home/lucasmnunes
  ```
- **Observações / pegadinhas:** Quando um caminho tem espaços, use `"$HOME/..."` ou `~/"..."`. Na dúvida sobre como o terminal vai interpretar algo, teste com `echo` antes.

### `cat`
- **Para que serve:** Junta arquivos e mostra o conteúdo.
- **Exemplo que rodei:** `cat /etc/hostname`
- **Resultado obtido:**
  ```text
  pop-os
  ```
- **Observações / pegadinhas:** Para arquivos grandes, como logs, o `cat` despeja tudo na tela de uma vez. Nesse caso é melhor usar `less` ou `tail`.

### `head`
- **Para que serve:** Exibe as primeiras linhas de um texto ou arquivo (10 linhas por padrão, para especificar usar -NUMERO_DE_LINHAS).
- **Exemplo que rodei:** `head diario.md`
- **Resultado obtido:**
  ```text
  # Diário de aprendizagem

  ## 2026-10-13 — Semana 1

  **Objetivo:** Entender o caminho da requisição

  ### Conceito: caminho da requisição

  1. O navegador consulta o DNS
  2. O navegador abre uma conexão com o IP
  ```
- **Observações / pegadinhas:** Pode ser usado para exibir as x primeiras linhas de um arquivo (`head diario.md`) ou de um comando (`ls | head -20`).

### `grep`
- **Para que serve:** Busca palavras, frases ou padrões de texto dentro de arquivos ou a partir do resultado de outros comandos.
- **Exemplo que rodei:** `grep "IP" diario.md`
- **Resultado obtido:**
  ```text
  2. O navegador abre uma conexão com o IP
  **Problema encontrado:** Erro silencioso, ao tentar buscar pelo IPv6 no código `dig www.google.com AAA +short` ao invés de `dig www.google.com AAAA +short`, não houve mensagem de erro, mas foi retornado o IPv4.
  **Hipótese** Acreditei que fossem IPs iguais
  ```
- **Observações / pegadinhas:** Diferencia maiúsculas de minúsculas. Use `-i` para ignorar essa diferença e `-n` para mostrar o número da linha. O `grep` não lê arquivos compactados (`.gz`); para eles, use `zgrep`.

## Informações do sistema

### `hostname`
- **Para que serve:** Exibe o nome da máquina.
- **Exemplo que rodei:** `hostname`
- **Resultado obtido:**
  ```text
  pop-os
  ```
- **Observações / pegadinhas:** O nome que aparece no prompt vem de um arquivo. Isso vale para quase tudo no Linux: configuração é texto num arquivo, normalmente em `/etc`.

### `whoami`
- **Para que serve:** Mostra quem é o usuário logado.
- **Exemplo que rodei:** `whoami`
- **Resultado obtido:**
  ```text
  lucasmnunes
  ```
- **Observações / pegadinhas:** Mostra só o nome. Para ver também os grupos, use `id`.

## Documentação e ajuda

### `whatis`
- **Para que serve:** Exibe uma descrição curta e resumida, em uma única linha, sobre a utilidade de qualquer comando do Linux.
- **Exemplo que rodei:** `whatis head`
- **Resultado obtido:**
  ```text
  head (1)             - output the first part of files
  ```
- **Observações / pegadinhas:** O `(1)` é a seção do manual. A seção 1 é a de comandos do usuário, e a 5, a de formatos de arquivo (ex.: `man 5 passwd`).

### `man`
- **Para que serve:** Exibe o manual completo e detalhado de praticamente qualquer comando do Linux.
- **Exemplo que rodei:** `man head`
- **Resultado obtido:**
  ```text
  HEAD(1)                          User Commands                          HEAD(1)

  NAME
         head - output the first part of files

  SYNOPSIS
         head [OPTION]... [FILE]...

  DESCRIPTION
         Print  the  first  10  lines  of each FILE to standard output.  With more than one FILE, precede each with a
         header giving the file name.
  ```
- **Observações / pegadinhas:** O manual abre no `less`: `/palavra` busca, `n` vai para a próxima ocorrência e `q` sai.

### `help`
- **Para que serve:** Exibe uma lista rápida com todas as opções e parâmetros que o comando aceita.
- **Exemplo que rodei:** `head --help`
- **Resultado obtido:**
  ```text
  Uso: head [OPÇÃO]... [ARQUIVO]...
  Emite as primeiras 10 linhas de cada ARQUIVO para saída padrão.
  Com mais de um ARQUIVO, precede cada um com um cabeçalho
  fornecendo o nome do arquivo.

  Se ARQUIVO não for especificado ou for -, lê a entrada padrão.

  Argumentos obrigatórios para opções longas também o são para opções curtas.
    -c, --bytes=[-]NÚM       emite os primeiros NÚM bytes de cada arquivo;
                               iniciando com "-", emite todos os bytes de cada
                               arquivo, exceto os NÚM últimos
  ```
- **Observações / pegadinhas:** Se digitado apenas `help`, funciona como um comando exclusivo do Bash. Serve apenas para comandos internos do sistema (chamados de *shell builtins*), que são comandos que não possuem um manual `man` próprio por fazerem parte do núcleo do terminal.

### `type`
- **Para que serve:** Exibe informação sobre o tipo de comando.
- **Exemplo que rodei:** `type cd`
- **Resultado obtido:**
  ```text
  cd é um comando interno do shell
  ```
- **Observações / pegadinhas:** Serve para descobrir se um comando é interno do shell (aí uso `help`), um alias ou um programa (aí uso `man`).

### `alias`
- **Para que serve:** Cria atalhos personalizados para comandos mais longos ou complexos no terminal do Linux.
- **Exemplo que rodei:** `alias`
- **Resultado obtido:**
  ```text
  alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'
  alias egrep='egrep --color=auto'
  alias fgrep='fgrep --color=auto'
  alias grep='grep --color=auto'
  alias l='ls -CF'
  alias la='ls -A'
  alias ll='ls -alF'
  alias ls='ls --color=auto'
  ```
- **Observações / pegadinhas:** Se criado um alias direto no terminal, ele vai sumir assim que fechar o terminal. Para que o atalho fique persistente, é preciso salvá-lo no arquivo de configuração do terminal.

## Usuários e permissões

### `id`
- **Para que serve:** Mostra o usuário, o número dele (UID) e os grupos dos quais ele faz parte.
- **Exemplo que rodei:** `id`
- **Resultado obtido:**
  ```text
  uid=1000(lucasmnunes) gid=1000(lucasmnunes) grupos=1000(lucasmnunes),4(adm),27(sudo),107(lpadmin)
  ```
- **Observações / pegadinhas:** O UID 0 é sempre o root. Usuários comuns começam em 1000. Os grupos definem o que você pode fazer: quem está no grupo `sudo` pode executar comandos como root, e quem está no `adm` pode ler os logs em `/var/log`.

### `ls -l` (lendo permissões)
- **Para que serve:** Mostra as permissões, o dono e o grupo de cada arquivo.
- **Exemplo que rodei:** `ls -l /etc/passwd /etc/shadow`
- **Resultado obtido:**
  ```text
  -rw-r--r-- 1 root root   2889 fev  5  2026 /etc/passwd
  -rw-r----- 1 root shadow 1404 fev  5  2026 /etc/shadow
  ```
- **Observações / pegadinhas:** O primeiro caractere é o tipo (`-` = arquivo, `d` = diretório). Depois vêm três blocos de `rwx`: dono, grupo e outros. `r` = ler, `w` = escrever, `x` = executar e `-` = sem permissão. O `/etc/passwd` pode ser lido por todos. O `/etc/shadow` só pode ser lido pelo root e pelo grupo `shadow`, porque guarda os hashes das senhas.

### `/etc/passwd`
- **Para que serve:** É o arquivo com a lista de usuários do sistema. Cada linha é um usuário, com campos separados por `:`.
- **Exemplo que rodei:** `grep lucasmnunes /etc/passwd`
- **Resultado obtido:**
  ```text
  lucasmnunes:x:1000:1000:Lucas Maglhães Nunes:/home/lucasmnunes:/bin/bash
  ```
- **Observações / pegadinhas:** Os campos são: usuário, senha, UID, GID, descrição, diretório pessoal e shell. O `x` no lugar da senha indica que ela não fica aqui, e sim no `/etc/shadow`. Apesar do nome, o `passwd` não guarda senhas.

### `/etc/shadow`
- **Para que serve:** Guarda o hash das senhas e as regras de expiração de cada usuário.
- **Exemplo que rodei:** `cat /etc/shadow` (sem sudo)
- **Resultado obtido:**
  ```text
  cat: /etc/shadow: Permissão negada
  ```
- **Observações / pegadinhas:** Ler esse arquivo exige `sudo`. **Nunca cole o conteúdo dele em documentação, chamado ou repositório**: com o hash, um atacante pode tentar descobrir a senha offline. O formato é `usuário:hash:datas de expiração...`.

### `sudo`
- **Para que serve:** Executa um comando com privilégios de root, se o seu usuário tiver permissão para isso.
- **Exemplo que rodei:** `sudo apt install bind9-dnsutils` (instalação do `dig`)
- **Resultado obtido:** o registro dessa execução no `/var/log/auth.log`:
  ```text
  2026-10-12T22:31:57.424718-03:00 pop-os sudo: lucasmnunes : TTY=pts/1 ; PWD=/home/lucasmnunes ; USER=root ; COMMAND=/usr/bin/apt install bind9-dnsutils
  ```
- **Observações / pegadinhas:** Todo uso de `sudo` fica registrado no `auth.log`: quem rodou, de qual pasta, como qual usuário e qual comando. Por isso o `auth.log` é uma das primeiras fontes numa investigação.

## Leitura de logs

### `less`
- **Para que serve:** Abre um arquivo para leitura com rolagem, sem carregar tudo na tela de uma vez.
- **Exemplo que rodei:** `less /var/log/dpkg.log.1`
- **Resultado obtido:** o arquivo abre em tela cheia, com rolagem.
- **Observações / pegadinhas:** Setas ou `espaço` rolam a tela, `/texto` busca, `n` vai para a próxima ocorrência, `G` vai para o fim, `g` para o início e `q` sai. Ele não altera o arquivo, então é seguro para ler logs.

### `tail`
- **Para que serve:** Exibe as últimas linhas de um arquivo (10 por padrão). Em logs, o mais recente fica no final.
- **Exemplo que rodei:** `tail -n 3 /var/log/dpkg.log.1`
- **Resultado obtido:**
  ```text
  2026-10-12 22:32:10 trigproc libc-bin:amd64 2.39-0ubuntu8.7 <none>
  2026-10-12 22:32:10 status half-configured libc-bin:amd64 2.39-0ubuntu8.7
  2026-10-12 22:32:10 status installed libc-bin:amd64 2.39-0ubuntu8.7
  ```
- **Observações / pegadinhas:** É o "oposto" do `head`. Para logs, quase sempre é mais útil que o `head`, porque o que interessa normalmente é o que aconteceu por último.

### `tail -f`
- **Para que serve:** Acompanha o arquivo em tempo real, mostrando cada linha nova assim que ela é escrita.
- **Exemplo que rodei:** `tail -f /var/log/auth.log` num terminal e, em outro, `sudo ls`.
- **Resultado obtido:** a linha do `sudo` apareceu na hora no primeiro terminal.
- **Observações / pegadinhas:** Sai com `Ctrl+C`. É útil para reproduzir um problema e ver o log "ao vivo" enquanto ele acontece.

### Rotação de logs
- **Para que serve:** O sistema renomeia e compacta os logs antigos periodicamente, para eles não crescerem sem limite.
- **Exemplo que rodei:** `ls /var/log/dpkg.log*`
- **Resultado obtido:**
  ```text
  /var/log/dpkg.log    /var/log/dpkg.log.2.gz  /var/log/dpkg.log.4.gz  /var/log/dpkg.log.6.gz
  /var/log/dpkg.log.1  /var/log/dpkg.log.3.gz  /var/log/dpkg.log.5.gz  /var/log/dpkg.log.7.gz
  ```
- **Observações / pegadinhas:** O `.log` é o atual, o `.log.1` é o anterior, e `.log.2.gz` em diante são os mais antigos, compactados. **Se o evento que você procura não está no log atual, pode estar num rotacionado.** Foi o que aconteceu na minha investigação de 25/10: o `dpkg.log` estava vazio e o registro estava no `dpkg.log.1`.

### `zgrep`
- **Para que serve:** Faz o mesmo que o `grep`, mas também lê arquivos compactados (`.gz`), sem precisar descompactar.
- **Exemplo que rodei:** `zgrep "sudo" /var/log/auth.log* | grep "22:3"`
- **Resultado obtido:**
  ```text
  /var/log/auth.log.1:2026-10-12T22:31:57.424718-03:00 pop-os sudo: lucasmnunes : TTY=pts/1 ; PWD=/home/lucasmnunes ; USER=root ; COMMAND=/usr/bin/apt install bind9-dnsutils
  ```
- **Observações / pegadinhas:** O `*` faz a busca passar por todos os arquivos rotacionados de uma vez. Com mais de um arquivo, cada linha começa com o nome do arquivo onde foi encontrada. Para esconder esse nome, use `-h`.

## Combinando comandos

### `|` (pipe)
- **Para que serve:** Pega a saída de um comando e passa como entrada para o próximo.
- **Exemplo que rodei:** `ls | head -2`
- **Resultado obtido:**
  ```text
  caderno_comandos.md
  diario.md
  ```
- **Observações / pegadinhas:** Dá para encadear vários: `zgrep "sudo" /var/log/auth.log* | grep "22:3" | head -5`. Cada comando filtra um pouco mais.

### `>` e `>>` (redirecionamento)
- **Para que serve:** Mandam a saída de um comando para um arquivo, em vez da tela.
- **Exemplo que rodei:**
  ```text
  echo "primeira linha" > teste.txt
  echo "segunda linha" >> teste.txt
  cat teste.txt
  ```
- **Resultado obtido:**
  ```text
  primeira linha
  segunda linha
  ```
- **Observações / pegadinhas:** O `>` **apaga** o conteúdo do arquivo e escreve por cima. O `>>` **acrescenta** no final. Errar um pelo outro pode apagar um arquivo inteiro sem nenhum aviso. Uso prático: salvar evidências, como `zgrep "sudo" /var/log/auth.log* > evidencias.txt`.
