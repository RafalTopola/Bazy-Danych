Laboratoria z Baz Danych


**Projekt (temat): System zarządzania frakcjami, postaciami i kontraktami (Cyberpunk 2077)**

---

1. **Opis tematu.**
Projekt dotyczy bazy danych dla systemu zarządzania frakcjami, dzielnicami, postaciami oraz kontraktami w świecie cyberpunku. Umożliwia odwzorowanie powiązań pomiędzy ugrupowaniami a należącymi do nich postaciami, przypisywanie zleceń do konkretnych lokalizacji oraz śledzenie udziału postaci w poszczególnych kontraktach wraz z pełnioną przez nie rolą.

---

2. **Struktura (5 tabel):**
- **frakcje** (przechowuje informacje o ugrupowaniach i organizacjach działających w świecie gry),
- **dzielnice** (opisuje lokalizacje, w których toczą się zlecenia, wraz z ich poziomem bezpieczeństwa/ryzyka),
- **postacie** (reprezentuje osoby występujące w systemie, podając ich nazwę lub ksywę, specjalizację przynależność do frakcji oraz poziom reputacji),
- **kontarakty** (zawiera zlecenia i zadania przypisane do konkretnej lokalizacji),
- **kontrakt_postacie** (tabela łącząca przypisująca konkretne postacie do kontraktów wraz z ich rolą w danym zleceniu).

---

3. **Relacje między tabelami:**
- `frakcje` --> `postacie` (1:N): (jedna frakcja może skupiać wiele postaci, a postać jest przypisana do jednej frakcji),
- `dzielnice` --> `kontrakty` (1:N): (w jednej dzielnicy może odbywać się wiele kontraktów, a konkretny kontrakt dotyczy jednej dzielnicy),
- `kontrakty` <--> `postacie` (N:M przez `kontrakt_postacie`): (relacja wiele-do-wielu rozbita na dwa powiązania 1:N za pomocą tabeli łączącej `kontrakt_postacie`).

---

4. **Diagram ERD.**

![Diagram ERD](projekt-aplikacji/Diagram_ERD.png)

---

5. **Instrukcja uruchomienia od zera.**
soon...

