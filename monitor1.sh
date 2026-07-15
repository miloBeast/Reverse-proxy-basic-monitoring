#!/bin/bash
LOGFILE=~/Desktop/reve/logs/access.log

echo "Sleduje sa $LOGFILE ..."
tail -F "$LOGFILE" | while read -r line; do
    ip=$(echo "$line" | awk '{print $1}')
    status=$(echo "$line" | awk '{print $9}')

    if [ "$status" == "401" ]; then
        count=$(grep "$ip" "$LOGFILE" | grep -c " 401 ")
        echo "$ip - neuspesne prihlasenie (401), celkovo dnes: $count"
    fi

    if [ "$status" == "404" ]; then
        echo "$ip - hladal neexistujucu cestu (404)"
    fi

    if [ "$status" -ge 500 ] 2>/dev/null; then
        echo "$ip - server error ($status)"
    fi
done
