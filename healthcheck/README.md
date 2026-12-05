# Health check em Bash

Script que verifica se uma URL responde e com que rapidez. Ele classifica o resultado, grava uma linha em `healthcheck.log` e sai com um código que outra ferramenta (cron, Zabbix, Nagios) pode ler.

## Uso

```bash
./healthcheck.sh URL [limite_em_segundos]   # limite padrão: 1 s
```

| Situação | Status | Código de saída |
|---|---|---|
| HTTP `200` dentro do limite | OK | `0` |
| HTTP `200` acima do limite | LENTO | `1` |
| Qualquer outro código, ou nenhuma resposta (`000`) | FALHA | `2` |
| Sem URL (uso incorreto) | — | `3` |

Os códigos de saída seguem o padrão dos plugins Nagios, que o Zabbix e outras ferramentas também entendem.

## Testes contra o [lab Nginx](../lab-nginx/) (03/12/2026)

```text
2026-12-03 12:37:51 | http://localhost:8080/get | 200 | 0.120231s | OK
2026-12-03 12:39:21 | http://localhost:8080/delay/2 | 200 | 2.010665s | LENTO
2026-12-03 12:39:43 | http://localhost:8080/delay/2 | 200 | 2.013439s | OK
2026-12-03 12:40:11 | http://localhost:8080/delay/5 | 504 | 3.026761s | FALHA
2026-12-03 12:41:42 | http://localhost:8080/get | 000 | 0.000306s | FALHA
```

| # | Cenário | Resultado | Saída |
|---|---|---|---|
| 1 | Linha de base | 200, OK | 0 |
| 2 | Resposta de 2 s, limite padrão de 1 s | 200, LENTO | 1 |
| 3 | Mesma resposta, limite de 3 s | 200, OK | 0 |
| 4 | Aplicação mais lenta que o `proxy_read_timeout` | 504, FALHA | 2 |
| 5 | Proxy parado (`docker compose stop proxy`) | 000, FALHA | 2 |

## O que aprendi

- **`200` não basta.** Os testes 2 e 3 têm a mesma resposta e resultados diferentes. "Lento" depende do limite que foi combinado.
- **`000` não é um código HTTP.** É o que o curl mostra quando ninguém respondeu. No teste 5 eu previ `502`, mas o 502 é uma resposta que o Nginx monta. Com o Nginx parado, a conexão foi recusada na hora (0,0003 s).
- **Para quem escalar:** `502`/`504` mostram que o proxy está de pé e o problema está atrás dele (aplicação). `000` mostra que nada respondeu (proxy, servidor, rede ou DNS).
- **O Bash não compara números decimais.** Por isso a comparação do tempo usa `awk`, com `LC_ALL=C` para não confundir vírgula e ponto.

## Limitações

- Confere só o código e o tempo, não o conteúdo da página.
- Faz uma requisição por vez. Para monitorar de verdade, precisaria rodar em intervalos (cron ou systemd timer) e alertar após várias falhas seguidas, para evitar falso positivo.
- O arquivo `healthcheck.log` não vai para o repositório. As linhas acima são cópia dele.
