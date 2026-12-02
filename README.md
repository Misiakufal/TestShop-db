# Baza katalogu TestShop

Katalog korzysta z PostgreSQL. Załóż osobne bazy do pracy lokalnej i testów E2E. Do każdej zastosuj schemat i dane startowe.

W PowerShellu ustaw `DATABASE_URL` na adres wybranej bazy i uruchom polecenie z katalogu `TestShop-db`.

```powershell
psql $env:DATABASE_URL -v ON_ERROR_STOP=1 --single-transaction `
  --file=migrations/001_create_games.sql `
  --file=migrations/002_create_orders.sql `
  --file=seeds/001_demo_games.sql
```

Ponowne zastosowanie danych startowych dodaje brakujące gry i zachowuje stan istniejących pozycji. Jeśli `psql` nie znajduje się w `PATH`, użyj pliku `psql.exe` z katalogu `bin` instalacji PostgreSQL.
