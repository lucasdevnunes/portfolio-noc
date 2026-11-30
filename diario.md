# Diário de aprendizagem

## 2026-10-13 — Semana 1

**Objetivo:** Entender o caminho da requisição

### Conceito: caminho da requisição

1. O navegador consulta o DNS
2. O navegador abre uma conexão com o IP
3. O servidor apresenta o certificado e é combinada a criptografia
4. O navegador envia a requisição HTTP
5. O servidor responde
6. O navegador monta a resposta

**O que fiz:** Usei o comando `curl -I https://www.google.com`

**O que aprendi:** Nessa conversa entre cliente e servidor, há muito mais informações do que parece.

**Dúvida:** Entender melhor as informações enviadas e recebidas.

### Conceito: certificado de segurança

**O que fiz:** Acessei `curl -I https://expired.badssl.com`, um endereço com o certificado expirado propositalmente para testes.

**O que aprendi:** Quando o certificado está expirado, a requisição HTTP não chega ao servidor, podendo causar falsa impressão de que está tudo bem por causa dos logs.

**Dúvida:** O que é o certificado em uma visão mais profunda?

### Conceito: declaração do cliente não é um fato

**O que fiz:** O user-agent foi alterado na requisição `curl https://httpbin.org/user-agent -A "Navegador Inventado 1.0"`

**O que aprendi:** O que o cliente manda na requisição deve ser visto como não verificado.

**Dúvida:** O que é exatamente a flag `-A`, quais outras podem ser usadas?

**Problema encontrado:** Erro silencioso, ao tentar buscar pelo IPv6 no código `dig www.google.com AAA +short` ao invés de `dig www.google.com AAAA +short`, não houve mensagem de erro, mas foi retornado o IPv4.

**Hipótese:** Acreditei que fossem IPs iguais

**Teste:** Rodei sem +short e olhei a QUESTION SECTION, confirmando que ele atribuiu como "A".

**Conclusão:** O dig não "desconsiderou" o AAA. Ele tratou AAA como outro domínio.

## 2026-10-25 — Semana 2 — Investigação: o que foi instalado em 12/10?

**Pergunta:** o que foi instalado em 12/10 às 22:32?

**Hipótese inicial:** "Acho que não instalei nada."

**Evidências:**

- **Fonte 1 — `/var/log/dpkg.log.1`:** pacote `bind9-dnsutils` instalado às 22:32:09, versão `1:9.18.39-0ubuntu0.24.04.7`, mais 4 dependências.
  ```text
  2026-10-12 22:32:09 install bind9-dnsutils:amd64 <none> 1:9.18.39-0ubuntu0.24.04.7
  ```
- **Fonte 2 — `/var/log/apt/history.log*`:** foi usado o comando `Commandline: apt install bind9-dnsutils` pelo usuário `Requested-By: lucasmnunes (1000)`.
- **Fonte 3 — `zgrep "sudo" /var/log/auth.log* | grep "22:3"`:**
  ```text
  /var/log/auth.log.1:2026-10-12T22:31:57.424718-03:00 pop-os sudo: lucasmnunes : TTY=pts/1 ; PWD=/home/lucasmnunes ; USER=root ; COMMAND=/usr/bin/apt install bind9-dnsutils
  ```
- **Fonte 4 — `curl -I https://www.google.com`:** `date: Tue, 13 Oct 2026 01:33:02 GMT`; convertendo, subtraindo 3, dá "segunda-feira, 12 de outubro de 2026 às 22:33:02".
- **Fonte 5 — `dig www.google.com AAA`:** `<<>> DiG 9.18.39-0ubuntu0.24.04.7-Ubuntu <<>>`, `;; WHEN: Mon Oct 12 23:04:00 -03 2026`

**Linha do tempo:**

| Horário (2026-10-12) (UTC-3) | Evento | Fonte |
|---|---|---|
| 22:31:57 | execução como root | `auth.log` |
| 22:32:08 | instalação do pacote | `history.log` |
| 22:32:09 | instalação do pacote | `dpkg.log` |
| 22:33:02 | comando curl | `date:` |
| 23:04:00 | comando dig | `WHEN:` |

**Conclusão:** Houve sim instalação (bind9-dnsutils:amd64, e as dependências bind9-libs:amd64, bind9-host:amd64, libmaxminddb0:amd64, libuv1t64:amd64), que foi feita na conta lucasmnunes, às 22:32:09 12/10/2026. A versão do dig `9.18.39-0ubuntu0.24.04.7` é a mesma mostrada na instalação indicando que para o comando ser utilizado o pacote foi instalado.

**Limitações:** Todas as fontes registram a conta lucasmnunes, e não a pessoa que estava usando o computador. Que fui eu é uma conclusão baseada no meu próprio uso, não nos logs.

**Lições:** Não podemos somente levar em conta a memória do usuário, devemos fazer uma varredura nos logs, muitas vezes em mais de uma fonte. Quando procurados os logs no `dpkg.log` estava vazio, pois a rotatividade dos logs já havia acontecido, sendo necessário procurar nos logs mais antigos como `dpkg.log.1` e `history.log.1.gz`.
## Rascunho de runbook — "O site não está funcionando"

**Objetivo:** transformar o que aprendi na Semana 1 sobre o caminho da requisição em um passo a passo de diagnóstico. A ideia é descobrir **em qual etapa** o problema está, e não apenas que "o site caiu".

**Passo 1 — Confirmar o problema**
- Anotar o horário, quem reportou e qual endereço exato foi acessado.
- Testar eu mesmo, porque o que o usuário relata é ponto de partida, não um fato.

**Passo 2 — DNS: o nome resolve para um IP?**
- `dig exemplo.com.br A +short` e `dig exemplo.com.br AAAA +short`
- Sem resposta ou com `NXDOMAIN` → **problema de DNS** (domínio expirado, registro apagado ou digitado errado). Conferir se o tipo do registro está certo (`AAAA`, não `AAA`).
- IP diferente do esperado → alguém alterou o DNS, ou o cache (TTL) ainda tem o valor antigo.

**Passo 3 — Conexão e TLS: o servidor responde e o certificado é válido?**
- `curl -v https://exemplo.com.br`
- `Connection refused` ou tempo esgotado → servidor ou serviço parado, ou firewall bloqueando a porta 443.
- Erro de certificado (expirado, nome errado) → **o problema acontece antes do HTTP**, então ele não aparece no log de acesso do servidor.

**Passo 4 — HTTP: o que o servidor respondeu?**
- `curl -I https://exemplo.com.br`
- `3xx` → redirecionamento: seguir com `curl -IL` para ver o destino final.
- `4xx` → erro do lado do cliente (ex.: `404`, endereço errado ou página removida).
- `5xx` → erro do lado do servidor (`500` = erro na aplicação; `502` = o proxy recebeu uma resposta inválida da aplicação ou não conseguiu falar com ela, por exemplo porque ela está parada; `504` = o proxy esperou e a aplicação não respondeu a tempo).

**Passo 5 — Desconfiar do `200`**
- `200` **não significa que funciona**: a página pode estar vazia, mostrando uma mensagem de erro ou lenta demais.
- Conferir o conteúdo (`curl -s https://exemplo.com.br | head`) e o tempo de resposta (`curl -o /dev/null -s -w "%{http_code} %{time_total}s\n" https://exemplo.com.br`).

**Passo 6 — Escalar ou resolver**
- Registrar a etapa em que o problema está e as evidências (comandos e saídas).
- DNS → responsável pelo domínio. Conexão/TLS → infraestrutura/hospedagem. `5xx` → time da aplicação.

**Passo 7 — Documentar**
- Horário de início, sintoma, etapa, evidências, ação tomada, para quem foi escalado e horário da resolução.

**Limitações:** este rascunho cobre um site acessado de fora. Ainda não cobre a análise dos logs do próprio servidor (journalctl, logs do Nginx/Apache), que vou estudar nas próximas semanas.

## 2026-11-29 — Lab: Nginx como proxy reverso — 502 × 504

**Objetivo:** Entender e como diferenciar lentidão de falta de serviço de um site de aplicação por trás de um proxy reverso, visualizando código HTTP, tempo de resposta e logs.

**Hipótese inicial:** com a aplicação lenta, o Nginx desiste no tempo limite e devolve 504. Com a aplicação parada, ele devolve 502 imediatamente, e o log vai mostrar um timeout de conexão.

**Ambiente:** dois contêineres com Docker Compose (arquivos em [`lab-nginx/`](lab-nginx/)):
- `proxy`: Nginx 1.27, o único exposto (porta 8080 da máquina - 80 do contêiner)
- `app`: httpbin, uma aplicação Python servida pelo Gunicorn, acessível só através do proxy
- Limites configurados no Nginx: `proxy_connect_timeout 2s` e `proxy_read_timeout 3s`

**Comando usado em todos os testes:**
```bash
curl -s -o /dev/null -w "%{http_code} %{time_total}s\n" http://localhost:8080/<caminho>
```

**Evidências:**

- **Teste 1 — Linha de base (`/get`):** `200 0.011137s`
  - O cabeçalho `Server: nginx/1.27.5` mostra que quem responde ao cliente é o proxy. Os cabeçalhos `Access-Control-*` vieram da aplicação, o que prova que a resposta passou por ela.
- **Teste 2 — Controle (`/delay/2`, abaixo do limite de 3 s):** `200 2.008636s`
- **Teste 3 — Aplicação lenta (`/delay/5`, acima do limite):** `504 3.018247s`
  ```text
  [error] upstream timed out (110: Operation timed out) while reading response header from upstream, ... upstream: "http://172.19.0.2:80/delay/5"
  ```
- **Teste 4 — Aplicação parada (`docker compose stop app`, `/get`):** `502 0.003293s`
  ```text
  [error] app could not be resolved (2: Server failure), client: 172.19.0.1, ... request: "GET /get HTTP/1.1"
  ```
- **Teste 5 — Recuperação (`docker compose start app`, `/get`):** `200 0.018309s`
  - O `docker compose ps` mostrou `app` "Up 2 minutes" e `proxy` "Up 39 minutes": só a aplicação caiu, o proxy ficou de pé o tempo todo.

**Linha do tempo:**

| Horário (UTC-3) | Evento | Resultado | Fonte |
|---|---|---|---|
| 29/11 23:58:22 | `GET /get` (linha de base) | 200 | `access.log` |
| 30/11 00:05:27 | `GET /delay/2` (controle) | 200 | `access.log` |
| 30/11 00:05:40 | `GET /delay/5` (app lenta) | 504 | `error.log` + `access.log` |
| 30/11 00:20:30 | `GET /get` com a app parada | 502 | `error.log` + `access.log` |
| depois de 00:20:30 | `GET /get` com a app religada | 200 | `curl` |

**Conclusão:**
- **504:** confirmado. O Nginx conectou, esperou a resposta e desistiu em 3,0 s, que é o `proxy_read_timeout`, e não nos 5 s que a aplicação levaria. O trecho `while reading response header` mostra que a falha foi na espera da resposta.
- **502:** o código e o tempo imediato se confirmaram, mas errei a causa. Não houve timeout de conexão: o Nginx falhou antes de conectar, porque o DNS interno do Docker não encontrou mais o contêiner parado. O tempo já denunciava o erro: 0,003 s é rápido demais para qualquer timeout.
- **O que aprendi:** o código depende da etapa em que o proxy falhou. Falha em resolver o nome ou em conectar (porta recusada) dá 502 imediato. Timeout de conexão ou de resposta dá 504, no tempo limite configurado. O `error.log` diz qual foi a etapa.

**Limitações:**
- Não testei o 502 mais comum na prática, `Connection refused`, que acontece quando o servidor está de pé mas o processo da aplicação morreu. No Docker, parar o contêiner remove o nome do DNS, então a falha aconteceu uma etapa antes.
- Não testei o timeout de conexão (504 `while connecting to upstream`).
- Tudo rodou numa única máquina, sem latência de rede real entre o proxy e a aplicação.

**Lições:**
- Em NOC, um 502 ou 504 diz que o proxy está de pé e o problema está atrás dele. A linha do `error.log` diz onde está o problema e para quem escalar.
- O tempo de resposta também é evidência, não só o código.
- O incidente só termina quando a recuperação é comprovada e comparada com a linha de base.
