#!/usr/bin/env bash

kodas=0
pavyko=0
klaida=0

bash failai/https-status.sh 200 >/dev/null || kodas="$?"

if [[ "$kodas" -eq 0 ]]; then
 echo "200 patikra pavyko"
 ((pavyko++))
else
 echo "200 patikra nepavyko"
 ((klaida++))
fi

bash failai/https-status.sh 500 >/dev/null || kodas="$?"

if [[ "$kodas" -eq 1 ]]; then
 echo "500 Patikra pavyko"
 ((pavyko++))
else
 echo "500 Patikra nepavyko"
 ((klaida++))
fi
echo "Pavyko $pavyko / $((pavyko+klaida))"

