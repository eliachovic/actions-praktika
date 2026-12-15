#!/usr/bin/env bash

PASS=0
FAIL=0

S=./vaisiai.sh

OUT=$(bash "$S" Obuolys Burokas)
KODAS=$?

if [[ "$OUT" == $'Pasirinktas vaisius: Obuolys\nPasirinktas vaisius: Burokas' ]] && [[ "$KODAS" -eq 0 ]]; then
 echo "✅ Du vaisiai"
 ((PASS++))
 exit 0
else
 echo "❌ Du vaisiai"
 ((FAIL++))
 exit 1
fi

echo "Islaikyta: $PASS / $((PASS + FAIL))"
