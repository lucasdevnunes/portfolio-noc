# Portfólio NOC — Diagnóstico, Linux e Logs

Registro dos meus estudos práticos para atuar em **NOC / Command Center**: diagnóstico de problemas web, administração básica de Linux e investigação de eventos por meio de logs.

Tudo aqui foi executado na minha própria máquina (Pop!_OS). As saídas de comandos são reais.

## Por onde começar

1. **[Investigação: o que foi instalado em 12/10?](diario.md)** (no diário, entrada de 25/10): uma instalação não documentada confirmada em 5 fontes independentes, com linha do tempo, conclusão e limitações.
2. **[Rascunho de runbook: "O site não está funcionando"](diario.md)** (no fim do diário): passo a passo para descobrir em qual etapa (DNS, conexão/TLS ou HTTP) o problema está, e quando escalar.
3. **[Lab: Nginx como proxy reverso, 502 × 504](diario.md)** (no fim do diário; arquivos em [`lab-nginx/`](lab-nginx/)): incidentes simulados (aplicação lenta e aplicação fora do ar) e diagnosticados pelo código HTTP, pelo tempo de resposta e pelo `error.log`.
4. **[Health check em Bash](healthcheck/)**: script que classifica uma URL como OK, LENTO ou FALHA, grava em log e sai com código no padrão Nagios. Testado contra o lab Nginx (200, 504 e proxy parado).
5. **[Caderno de comandos](caderno_comandos.md)**: comandos Linux com exemplo, saída obtida e pegadinhas.
6. **[Glossário](glossario.md)**: conceitos de redes e web com as minhas palavras.

## O que pratiquei

- **Redes e web:** caminho de uma requisição (DNS → TCP → TLS → HTTP), registros A/AAAA, TTL, códigos de status HTTP, certificados, `dig` e `curl`
- **Linux:** navegação, usuários e grupos, permissões, `/etc/passwd` e `/etc/shadow`, `sudo`
- **Logs:** `auth.log`, `dpkg.log` e `apt/history.log`, rotação de logs, `less`, `tail -f`, `grep` e `zgrep`
- **Proxy reverso:** Nginx com Docker Compose na frente de uma aplicação Python (Gunicorn), timeouts e leitura do `access.log` e do `error.log`
- **Scripts:** health check em Bash com `curl`, códigos de saída e registro em log
- **Método:** cada investigação segue pergunta → hipótese → evidências → conclusão → limitações

## Próximos passos

- [x] Script de health check em Bash (status HTTP e tempo de resposta, gravados em log)
- [ ] Monitoramento com Zabbix
- [x] Nginx como proxy reverso, provocando e diagnosticando erros 502 e 504
- [ ] Processos, serviços e `journalctl`

## Sobre

Estudos desenvolvidos com acompanhamento de mentoria e com apoio de IA (Claude Code) para tirar dúvidas e revisar o texto.

**Lucas Magalhães Nunes** — Graduando em TI (UNIVESP) · AWS Certified Cloud Practitioner
[LinkedIn](https://www.linkedin.com/in/lucasdevnunes/)
