# Projekt (temat): System zarządzania frakcjami, postaciami i kontraktami (Cyberpunk 2077)


## 1. Opis tematu.
Projekt dotyczy bazy danych dla systemu zarządzania frakcjami, dzielnicami, postaciami oraz kontraktami w świecie cyberpunku. Umożliwia odwzorowanie powiązań pomiędzy ugrupowaniami a należącymi do nich postaciami, przypisywanie zleceń do konkretnych lokalizacji oraz śledzenie udziału postaci w poszczególnych kontraktach wraz z pełnioną przez nie rolą.


## 2. Struktura (5 tabel):
- **frakcje** (przechowuje informacje o ugrupowaniach i organizacjach działających w świecie gry),
- **dzielnice** (opisuje lokalizacje, w których toczą się zlecenia, wraz z ich poziomem bezpieczeństwa/ryzyka),
- **postacie** (reprezentuje osoby występujące w systemie, podając ich nazwę lub ksywę, specjalizację, przynależność do frakcji oraz poziom reputacji),
- **kontrakty** (zawiera zlecenia i zadania przypisane do konkretnej lokalizacji),
- **kontrakt_postacie** (tabela łącząca przypisująca konkretne postacie do kontraktów wraz z ich rolą w danym zleceniu).


## 3. Relacje między tabelami:
- `frakcje` --> `postacie` (1:N): (jedna frakcja może skupiać wiele postaci, a postać jest przypisana do jednej frakcji),
- `dzielnice` --> `kontrakty` (1:N): (w jednej dzielnicy może odbywać się wiele kontraktów, a konkretny kontrakt dotyczy jednej dzielnicy),
- `kontrakty` <--> `postacie` (N:M przez `kontrakt_postacie`): (relacja wiele-do-wielu rozbita na dwa powiązania 1:N za pomocą tabeli łączącej `kontrakt_postacie`).


## 4. Diagram ERD.

![Diagram ERD](projekt-aplikacji/Diagram_ERD.png)


## 5. Instrukcja uruchomienia od zera.
### Co jest potrzebne?

#### Pliki z repozytorium
- pobierz z GitHuba folder `projekt-aplikacji` (kod aplikacji, `.env.example`, `schema.sql`, `seed.sql`),
- pobierz również co najmniej folder `Lab1` (żeby mieć `docker-compose.yml` do postawienia bazy i pgAdmina),
- pozostałe foldery/pliki z repozytorium można pobrać, ale dotyczą innych zadań z zajęć i nie są wymagane ani nie wpływają bezpośrednio na działanie samego projektu.

#### Narzędzia i biblioteki
- Docker Desktop (`docker compose`),
- Python 3 (najlepiej z dodanym `PATH`, po instalacji otwórz nowy terminal / VS Code),
- biblioteki Pythona: `flask`, `python-dotenv`, `pg8000` (`pip install flask python-dotenv pg8000`),
- klient `psql` (opcjonalnie można użyć `psql` wewnątrz kontenera `bd_postgres` lub pgAdmina),
- Visual Studio Code (opcjonalnie: ułatwia pracę, bo przejrzyście pokazuje strukturę folderów i plików projektu oraz pozwala wygodnie uruchamiać wbudowany terminal w jednym miejscu).


### 1) Uruchomienie bazy danych (PostgreSQL + pgAdmin w Dockerze)
- przejdź do katalogu `Lab1` (gdzie znajduje się `docker-compose.yml`),
- pierwsze uruchomienie: `docker compose up -d`,
- kolejne uruchomienia (gdy kontenery już istnieją): `docker compose start`,
- podgląd statusu: `docker compose ps`,
- pgAdmin: `http://localhost:8080` (dane z konfiguracji projektu),
- dane w kontenerze są zapisywane w lokalnym wolumenie — zmiany na jednym komputerze (np. laptopie) nie wpływają na bazę na innym (np. PC).


### 2) Inicjalizacja schematu i danych testowych (tylko na świeżej bazie)
Z poziomu `Lab1` (gdy `projekt-aplikacji` leży obok):
- `docker exec -i bd_postgres psql -U student -d cwiczenia < ..\projekt-aplikacji\schema.sql`
- `docker exec -i bd_postgres psql -U student -d cwiczenia < ..\projekt-aplikacji\seed.sql`
- uwaga: ponowne uruchomienie `seed.sql` na tych samych danych może zwrócić błędy unikalności (`UNIQUE`) lub klucza głównego.


### 3) Konfiguracja połączenia (`.env`)
- W katalogu `projekt-aplikacji` utwórz plik `.env` na podstawie `.env.example`,
- Plik `.env` pozostaje lokalny (powinien być w `.gitignore`) i nie jest commitowany do repozytorium — w repozytorium trzymamy wyłącznie szablon `.env.example`,
- Uzupełnij parametry zgodnie z lokalnym kontenerem z `docker-compose.yml` (domyślnie: host `127.0.0.1` lub `localhost`, port `5432`, baza `cwiczenia`, użytkownik `student`, hasło testowe `student` [domyślne wartości z konfiguracji zajęć, tylko do użytku lokalnego]),
- Poprawne wczytanie danych na stronie po starcie aplikacji potwierdza, że konfiguracja połączenia działa.


### 4) Uruchomienie aplikacji
- upewnij się, że Python 3 oraz biblioteki z sekcji „Co jest potrzebne?” są zainstalowane (w razie potrzeby otwórz nowy terminal, aby pobrał aktualny `PATH`),
- przejdź do katalogu `projekt-aplikacji`,
- uruchom serwer: `python app.py`,
- otwórz w przeglądarce `http://127.0.0.1:5000` (zatrzymanie serwera: `Ctrl+C` w terminalu).


### 5) Dodatkowe informacje
- zatrzymanie bazy i pgAdmina (bez usuwania danych): przejdź do `Lab1` i wykonaj `docker compose stop`,
- ponowne uruchomienie po przerwie: w `Lab1` użyj `docker compose start` (nie trzeba powtarzać `schema.sql` ani `seed.sql`),
- ponownie uruchom serwer aplikacji (`python app.py` w katalogu `projekt-aplikacji`).