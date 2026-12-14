#!/usr/bin/env bash

kodas=0
pavyko=0
klaida=0

./failai/https-status.sh 20 2>/dev/null || kodas=$?

if [[ "$kodas" -eq 0 ]]; then
 echo "patykra pavyko"
 ((pavyko++))
else
 echo "patykra nepaviko"
 ((klaida++))
fi

echo "Pavyko $pavyko / $((pavyko+klaida))"
