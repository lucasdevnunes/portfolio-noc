#!/usr/bin/env bash

URL="$1"
LIMITE="${2:-1}"
TIMEOUT=10
LOG="$(dirname "$0")/healthcheck.log"

if [ -z "$URL" ]; then
    echo "Uso: $0 URL [limite_em_segundos]" >&2
    exit 3
fi

read -r CODIGO TEMPO <<< "$(curl -s -o /dev/null --max-time "$TIMEOUT" \
    -w "%{http_code} %{time_total}" "$URL")"

LENTO=$(LC_ALL=C awk -v t="$TEMPO" -v l="$LIMITE" 'BEGIN { print (t > l) ? 1 : 0 }')

if [ "$CODIGO" = "200" ] && [ "$LENTO" = "0" ]; then
    STATUS="OK";    SAIDA=0
elif [ "$CODIGO" = "200" ]; then
    STATUS="LENTO"; SAIDA=1
else
    STATUS="FALHA"; SAIDA=2
fi

LINHA="$(date '+%Y-%m-%d %H:%M:%S') | $URL | $CODIGO | ${TEMPO}s | $STATUS"
echo "$LINHA" >> "$LOG"
echo "$LINHA"

exit "$SAIDA"
