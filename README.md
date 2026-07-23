# Reverse-proxy-basic-monitoring

## Architektúra
- Nginx reverse proxy ako jediný vstupný bod, smerujúci požiadavky podľa URL cesty (/appka1/, /appka2/, /appka3/).
- Požiadavky sú smerované na 3 nezávislé backend kontajnery (nginx + statický HTML), izolované v internej Docker sieti bez priameho prístupu zvonka.
- Implementovaná HTTP Basic Auth s vlastnými prihlasovacími údajmi pre každú backend appku (htpasswd).
- Access/error logy nginx mapované na hostiteľa pre analýzu mimo kontajnera.

## Monitoring
- Vďaka centralizovanému logovaniu script monitor1.sh sleduje access logy v reálnom čase (401, 404 a server error).
- Script simulate_bruteforce.sh simuluje 10 po sebe idúcich neúspešných prihlásení.
