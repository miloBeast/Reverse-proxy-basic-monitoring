#!/bin/bash

URL="http://localhost:1020/appka3/"
USER="admin3"

echo "Simulujem 10 neuspesnych prihlaseni na $URL ..."

for i in {1..10}; do
    echo "Pokus $i:"
    curl -s -o /dev/null -w "  Status: %{http_code}\n" -u "$USER:zleheslo$i" "$URL"
    sleep 0.5
done

echo "Hotovo."
