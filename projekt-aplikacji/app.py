from flask import Flask, render_template, request, flash, redirect, url_for 
from db import get_connection

app = Flask(__name__)
# Pieczęć do podpisywania ciasteczek (bez tego nie działa flash())
app.secret_key = "dev_secret_key"

# Dozwolone mapowanie kolumn do sortowania (biała lista chroni ORDER BY przed SQL injection)
SORT_POSTACIE = {
    "id": "p.id",
    "nazwa": "p.nazwa",
    "specjalizacja": "p.specjalizacja",
    "frakcja": "f.nazwa",
    "reputacja": "p.reputacja",
}

SORT_FRAKCJE = {
    "id": "id",
    "nazwa": "nazwa",
    "typ_frakcji": "typ_frakcji",
    "poziom_wplywow": "poziom_wplywow",
    "status": "status",
}

SORT_KONTRAKTY = {
    "id": "k.id",
    "tytul": "k.tytul",
    "typ_kontraktu": "k.typ_kontraktu",
    "dzielnica": "d.nazwa",
    "stawka_eurodolary": "k.stawka_eurodolary",
    "status": "k.status",
}


@app.route("/")
def index():
    return render_template("index.html")


@app.route("/postacie")
def postacie():
    q = request.args.get("q", "").strip()
    sort_key = request.args.get("sort", "id")
    direction = "desc" if request.args.get("direction") == "desc" else "asc"

    # Bezpieczne mapowanie sortowania i kierunku (ochrona ORDER BY przed SQL injection)
    order_column = SORT_POSTACIE.get(sort_key, "p.id")
    order_direction = "DESC" if direction == "desc" else "ASC"

    where_sql = ""
    params = []
    if q:
        # Szukanie po frazie w kilku kolumnach z parametrami %s (bez sklejania tekstu z URL)
        where_sql = """
            WHERE (
                p.nazwa ILIKE %s
                OR p.specjalizacja ILIKE %s
                OR f.nazwa ILIKE %s
            )
        """
        pattern = f"%{q}%"
        params = [pattern, pattern, pattern]

    conn = get_connection()
    try:
        # JOIN łączy postać z nazwą frakcji, p.id na końcu stabilizuje kolejność przy remisach
        rows = conn.execute(
            f"""
            SELECT
                p.id,
                p.nazwa,
                p.specjalizacja,
                p.reputacja,
                f.nazwa AS frakcja
            FROM postacie p
            JOIN frakcje f ON p.frakcja_id = f.id
            {where_sql}
            ORDER BY {order_column} {order_direction}, p.id
            """,
            params or None,
        ).fetchall()
    finally:
        conn.close()

    return render_template(
        "postacie.html", 
        postacie=rows, 
        q=q,
        sort=sort_key,
        direction=direction,
        )


@app.route("/postacie/nowa", methods=["GET", "POST"])
def postacie_nowa():
    conn = get_connection()
    try:
        # Lista frakcji do <select> w formularzu (potrzebna w GET oraz przy błędach POST)
        frakcje_lista = conn.execute(
            "SELECT id, nazwa FROM frakcje ORDER BY nazwa ASC"
        ).fetchall()

        if request.method == "POST":
            nazwa = request.form["nazwa"].strip()
            specjalizacja = request.form["specjalizacja"].strip()
            surowy_frakcja_id = request.form["frakcja_id"].strip()
            surowa_reputacja = request.form["reputacja"].strip()

            # Kopia wpisanych pól, żeby przy błędzie nie tracić formularza
            robocza = {
                "nazwa": nazwa,
                "specjalizacja": specjalizacja,
                "frakcja_id": surowy_frakcja_id,
                "reputacja": surowa_reputacja,
            }

            try:
                frakcja_id = int(surowy_frakcja_id)
                reputacja = int(surowa_reputacja)
            except ValueError:
                flash("Frakcja i reputacja muszą być liczbami całkowitymi.")
                return render_template("postacie_form.html", tryb="dodaj", postac=robocza, frakcje=frakcje_lista)

            # Walidacja zgodna z ograniczeniami tabeli (NOT NULL, długość, CHECK)
            if not nazwa or not specjalizacja:
                flash("Nazwa i specjalizacja są wymagane.")
                return render_template("postacie_form.html", tryb="dodaj", postac=robocza, frakcje=frakcje_lista)
            if len(nazwa) > 100 or len(specjalizacja) > 100:
                flash("Nazwa i specjalizacja mogą mieć maksymalnie 100 znaków.")
                return render_template("postacie_form.html", tryb="dodaj", postac=robocza, frakcje=frakcje_lista)
            if not 0 <= reputacja <= 50:
                flash("Reputacja musi mieścić się w zakresie 0–50.")
                return render_template("postacie_form.html", tryb="dodaj", postac=robocza, frakcje=frakcje_lista)

            try:
                # Parametryzowane %s chronią przed SQL injection, commit() zatwierdza transakcję
                conn.execute(
                    """
                    INSERT INTO postacie (nazwa, specjalizacja, frakcja_id, reputacja)
                    VALUES (%s, %s, %s, %s)
                    """,
                    [nazwa, specjalizacja, frakcja_id, reputacja],
                )
                conn.commit()
                flash("Dodano postać.")
                return redirect(url_for("postacie"))
            except Exception:
                # Wycofujemy transakcję (np. przy zajętej nazwie UNIQUE lub nieistniejącym frakcja_id)
                conn.rollback()
                flash("Nie udało się dodać postaci (sprawdź, czy nazwa nie jest już zajęta).")
                return render_template("postacie_form.html", tryb="dodaj", postac=robocza, frakcje=frakcje_lista)

        return render_template("postacie_form.html", tryb="dodaj", postac={}, frakcje=frakcje_lista)
    finally:
        conn.close()


@app.route("/postacie/<int:postac_id>/edytuj", methods=["GET", "POST"])
def postacie_edytuj(postac_id):
    conn = get_connection()
    try:
        # Lista frakcji do <select> w formularzu (potrzebna w GET oraz przy błędach POST)
        frakcje_lista = conn.execute(
            "SELECT id, nazwa FROM frakcje ORDER BY nazwa ASC"
        ).fetchall()

        if request.method == "POST":
            nazwa = request.form["nazwa"].strip()
            specjalizacja = request.form["specjalizacja"].strip()
            surowy_frakcja_id = request.form["frakcja_id"].strip()
            surowa_reputacja = request.form["reputacja"].strip()

            # Kopia wpisanych pól (wraz z id), żeby przy błędzie nie tracić formularza
            robocza = {
                "id": postac_id,
                "nazwa": nazwa,
                "specjalizacja": specjalizacja,
                "frakcja_id": surowy_frakcja_id,
                "reputacja": surowa_reputacja,
            }

            try:
                frakcja_id = int(surowy_frakcja_id)
                reputacja = int(surowa_reputacja)
            except ValueError:
                flash("Frakcja i reputacja muszą być liczbami całkowitymi.")
                return render_template("postacie_form.html", tryb="edytuj", postac=robocza, frakcje=frakcje_lista)

            # Walidacja zgodna z ograniczeniami tabeli (NOT NULL, długość, CHECK).
            if not nazwa or not specjalizacja:
                flash("Nazwa i specjalizacja są wymagane.")
                return render_template("postacie_form.html", tryb="edytuj", postac=robocza, frakcje=frakcje_lista)
            if len(nazwa) > 100 or len(specjalizacja) > 100:
                flash("Nazwa i specjalizacja mogą mieć maksymalnie 100 znaków.")
                return render_template("postacie_form.html", tryb="edytuj", postac=robocza, frakcje=frakcje_lista)
            if not 0 <= reputacja <= 50:
                flash("Reputacja musi mieścić się w zakresie 0–50.")
                return render_template("postacie_form.html", tryb="edytuj", postac=robocza, frakcje=frakcje_lista)

            try:
                # UPDATE zmienia tylko rekord o konkretnym id, bez WHERE nadpisałby całą tabelę
                cur = conn.execute(
                    """
                    UPDATE postacie
                    SET nazwa = %s,
                        specjalizacja = %s,
                        frakcja_id = %s,
                        reputacja = %s
                    WHERE id = %s
                    """,
                    [nazwa, specjalizacja, frakcja_id, reputacja, postac_id],
                )
                if cur.rowcount == 0:
                    conn.rollback()
                    flash("Nie znaleziono postaci do edycji.")
                    return redirect(url_for("postacie"))

                conn.commit()
                flash("Zaktualizowano postać.")
                return redirect(url_for("postacie"))
            except Exception:
                # Wycofujemy transakcję (np. zajęta nazwa UNIQUE lub nieistniejący klucz obcy frakcja_id)
                conn.rollback()
                flash("Nie udało się zapisać zmian (sprawdź nazwę oraz wybraną frakcję).")
                return render_template("postacie_form.html", tryb="edytuj", postac=robocza, frakcje=frakcje_lista)

        # Dla GET pobieramy obecne dane postaci z bazy, żeby wypełnić formularz
        row = conn.execute(
            """
            SELECT id, nazwa, specjalizacja, frakcja_id, reputacja
            FROM postacie
            WHERE id = %s
            """,
            [postac_id],
        ).fetchone()

        if row is None:
            flash("Nie znaleziono takiej postaci.")
            return redirect(url_for("postacie"))

        return render_template("postacie_form.html", tryb="edytuj", postac=row, frakcje=frakcje_lista)
    finally:
        conn.close()


@app.route("/postacie/<int:postac_id>/usun", methods=["POST"])
def postacie_usun(postac_id):
    conn = get_connection()
    try:
        # DELETE usuwa tylko wskazany rekord, bez WHERE wyczyściłby całą tabelę
        cur = conn.execute(
            "DELETE FROM postacie WHERE id = %s",
            [postac_id],
        )
        if cur.rowcount == 0:
            conn.rollback()
            flash("Nie znaleziono postaci do usunięcia.")
            return redirect(url_for("postacie"))

        conn.commit()
        flash("Usunięto postać.")
    except Exception:
        # Wycofujemy transakcję (np. gdyby inne tabele blokowały usunięcie kluczem obcym)
        conn.rollback()
        flash("Nie można usunąć postaci (prawdopodobnie jest powiązana z innymi rekordami).")
    finally:
        conn.close()

    return redirect(url_for("postacie"))


@app.route("/frakcje")
def frakcje():
    q = request.args.get("q", "").strip()
    sort_key = request.args.get("sort", "id")
    direction = "desc" if request.args.get("direction") == "desc" else "asc"

    sort_column = SORT_FRAKCJE.get(sort_key, "id")
    order_direction = "DESC" if direction == "desc" else "ASC"

    where_sql = ""
    params = []
    if q:
        where_sql = """
            WHERE (
                nazwa ILIKE %s
                OR typ_frakcji ILIKE %s
                OR status ILIKE %s
            )
        """
        pattern = f"%{q}%"
        params = [pattern, pattern, pattern]

    conn = get_connection()
    try:
        # Prosty SELECT bez JOIN-a (brak powiązań z innymi tabelami) id stabilizuje kolejność
        rows = conn.execute(
            f"""
            SELECT id, nazwa, typ_frakcji, poziom_wplywow, status
            FROM frakcje
            {where_sql}
            ORDER BY {sort_column} {order_direction}, id 
            """,
            params or None,
        ).fetchall()
    finally:
        conn.close()

    return render_template(
        "frakcje.html", 
        frakcje=rows,
        q=q,
        sort=sort_key,
        direction=direction,
        )


@app.route("/frakcje/nowa", methods=["GET", "POST"])
def frakcje_nowa():
    if request.method == "POST":
        nazwa = request.form["nazwa"].strip()
        typ_frakcji = request.form["typ_frakcji"].strip()
        status = request.form["status"].strip()
        surowy_poziom = request.form["poziom_wplywow"].strip()

        # Kopia wpisanych pól, żeby przy błędzie nie tracić formularza
        robocza = {
            "nazwa": nazwa,
            "typ_frakcji": typ_frakcji,
            "poziom_wplywow": surowy_poziom,
            "status": status,
        }

        try:
            poziom = int(surowy_poziom)
        except ValueError:
            flash("Poziom wpływów musi być liczbą całkowitą.")
            return render_template("frakcje_form.html", tryb="dodaj", frakcja=robocza)

        # Walidacja zgodna z ograniczeniami tabeli (NOT NULL, długość, CHECK)
        if not nazwa or not typ_frakcji:
            flash("Nazwa i typ frakcji są wymagane.")
            return render_template("frakcje_form.html", tryb="dodaj", frakcja=robocza)
        if len(nazwa) > 100 or len(typ_frakcji) > 100:
            flash("Nazwa i typ frakcji mogą mieć maksymalnie 100 znaków.")
            return render_template("frakcje_form.html", tryb="dodaj", frakcja=robocza)
        if not 0 <= poziom <= 100:
            flash("Poziom wpływów musi mieścić się w zakresie 0–100.")
            return render_template("frakcje_form.html", tryb="dodaj", frakcja=robocza)
        if status not in ("aktywna", "upadla"):
            flash("Nieprawidłowy status frakcji.")
            return render_template("frakcje_form.html", tryb="dodaj", frakcja=robocza)

        conn = get_connection()
        try:
            # Parametryzowane %s chronią przed SQL injection, commit() zatwierdza transakcję
            conn.execute(
                """
                INSERT INTO frakcje (nazwa, typ_frakcji, poziom_wplywow, status)
                VALUES (%s, %s, %s, %s)
                """,
                [nazwa, typ_frakcji, poziom, status],
            )
            conn.commit()
            flash("Dodano frakcję.")
            return redirect(url_for("frakcje"))
        except Exception:
            # Wycofujemy transakcję (np. przy UNIQUE na nazwie) i wracamy z roboczymi danymi
            conn.rollback()
            flash("Nie udało się dodać frakcji (sprawdź, czy nazwa nie jest już zajęta).")
            return render_template("frakcje_form.html", tryb="dodaj", frakcja=robocza)
        finally:
            conn.close()

    return render_template("frakcje_form.html", tryb="dodaj", frakcja={})


@app.route("/frakcje/<int:frakcja_id>/edytuj", methods=["GET", "POST"])
def frakcje_edytuj(frakcja_id):
    conn = get_connection()
    try:
        if request.method == "POST":
            nazwa = request.form["nazwa"].strip()
            typ_frakcji = request.form["typ_frakcji"].strip()
            status = request.form["status"].strip()
            surowy_poziom = request.form["poziom_wplywow"].strip()

            # Kopia wpisanych pól (wraz z id), żeby przy błędzie nie tracić formularza
            robocza = {
                "id": frakcja_id,
                "nazwa": nazwa,
                "typ_frakcji": typ_frakcji,
                "poziom_wplywow": surowy_poziom,
                "status": status,
            }

            try:
                poziom = int(surowy_poziom)
            except ValueError:
                flash("Poziom wpływów musi być liczbą całkowitą.")
                return render_template("frakcje_form.html", tryb="edytuj", frakcja=robocza)

            if not nazwa or not typ_frakcji:
                flash("Nazwa i typ frakcji są wymagane.")
                return render_template("frakcje_form.html", tryb="edytuj", frakcja=robocza)
            if len(nazwa) > 100 or len(typ_frakcji) > 100:
                flash("Nazwa i typ frakcji mogą mieć maksymalnie 100 znaków.")
                return render_template("frakcje_form.html", tryb="edytuj", frakcja=robocza)
            if not 0 <= poziom <= 100:
                flash("Poziom wpływów musi mieścić się w zakresie 0–100.")
                return render_template("frakcje_form.html", tryb="edytuj", frakcja=robocza)
            if status not in ("aktywna", "upadla"):
                flash("Nieprawidłowy status frakcji.")
                return render_template("frakcje_form.html", tryb="edytuj", frakcja=robocza)

            try:
                # UPDATE zmienia tylko rekord o konkretnym id, bez WHERE nadpisałby całą tabelę
                cur = conn.execute(
                    """
                    UPDATE frakcje
                    SET nazwa = %s,
                        typ_frakcji = %s,
                        poziom_wplywow = %s,
                        status = %s
                    WHERE id = %s
                    """,
                    [nazwa, typ_frakcji, poziom, status, frakcja_id],
                )
                if cur.rowcount == 0:
                    conn.rollback()
                    flash("Nie znaleziono frakcji do edycji.")
                    return redirect(url_for("frakcje"))

                conn.commit()
                flash("Zaktualizowano frakcję.")
                return redirect(url_for("frakcje"))
            except Exception:
                conn.rollback()
                flash("Nie udało się zapisać zmian (sprawdź, czy nazwa nie jest już zajęta).")
                return render_template("frakcje_form.html", tryb="edytuj", frakcja=robocza)

        # Dla GET pobieramy obecne dane z bazy, żeby wypełnić formularz
        row = conn.execute(
            """
            SELECT id, nazwa, typ_frakcji, poziom_wplywow, status
            FROM frakcje
            WHERE id = %s
            """,
            [frakcja_id],
        ).fetchone()

        if row is None:
            flash("Nie znaleziono takiej frakcji.")
            return redirect(url_for("frakcje"))

        return render_template("frakcje_form.html", tryb="edytuj", frakcja=row)
    finally:
        conn.close()


@app.route("/frakcje/<int:frakcja_id>/usun", methods=["POST"])
def frakcje_usun(frakcja_id):
    conn = get_connection()
    try:
        # DELETE usuwa tylko wskazany rekord, bez WHERE wyczyściłby całą tabelę
        cur = conn.execute(
            "DELETE FROM frakcje WHERE id = %s",
            [frakcja_id],
        )
        if cur.rowcount == 0:
            conn.rollback()
            flash("Nie znaleziono frakcji do usunięcia.")
            return redirect(url_for("frakcje"))

        conn.commit()
        flash("Usunięto frakcję.")
    except Exception:
        # Najczęściej błąd klucza obcego, gdy do frakcji są przypisane postacie
        conn.rollback()
        flash("Nie można usunąć frakcji (prawdopodobnie są do niej przypisane postacie).")
    finally:
        conn.close()

    return redirect(url_for("frakcje"))


@app.route("/kontrakty")
def kontrakty():
    q = request.args.get("q", "").strip()
    sort_key = request.args.get("sort", "id")
    direction = "desc" if request.args.get("direction") == "desc" else "asc"

    sort_column = SORT_KONTRAKTY.get(sort_key, "k.id")
    order_direction = "DESC" if direction == "desc" else "ASC"

    where_sql = ""
    params = []
    if q:
        # stawka_eurodolary jest liczbą, więc nie wrzucamy jej do ILIKE
        where_sql = """
            WHERE (
                k.tytul ILIKE %s
                OR k.typ_kontraktu ILIKE %s
                OR d.nazwa ILIKE %s
                OR k.status ILIKE %s
            )
        """
        pattern = f"%{q}%"
        params = [pattern, pattern, pattern, pattern]

    conn = get_connection()
    try:
        rows = conn.execute(
            f"""
            SELECT
                k.id,
                k.tytul,
                k.typ_kontraktu,
                d.nazwa AS dzielnica_nazwa,
                k.stawka_eurodolary,
                k.status
            FROM kontrakty k
            JOIN dzielnice d ON k.dzielnica_id = d.id
            {where_sql}
            ORDER BY {sort_column} {order_direction}, k.id ASC
            """,
            params or None,
        ).fetchall()
    finally:
        conn.close()

    return render_template(
        "kontrakty.html",
        kontrakty=rows,
        q=q,
        sort=sort_key,
        direction=direction,
    )


@app.route("/kontrakty/<int:kontrakt_id>", methods=["GET", "POST"])
def kontrakt_szczegoly(kontrakt_id):
    conn = get_connection()
    try:
        if request.method == "POST":
            surowy_postac_id = request.form["postac_id"].strip()
            rola = request.form["rola_w_kontrakcie"].strip()

            try:
                postac_id = int(surowy_postac_id)
            except ValueError:
                flash("Wybierz poprawną postać z listy.")
                return redirect(url_for("kontrakt_szczegoly", kontrakt_id=kontrakt_id))

            if not rola:
                flash("Rola w kontrakcie jest wymagana.")
                return redirect(url_for("kontrakt_szczegoly", kontrakt_id=kontrakt_id))
            if len(rola) > 100:
                flash("Rola w kontrakcie może mieć maksymalnie 100 znaków.")
                return redirect(url_for("kontrakt_szczegoly", kontrakt_id=kontrakt_id))

            try:
                # Klucz główny (kontrakt_id, postac_id) blokuje duplikat tej samej postaci w kontrakcie
                conn.execute(
                    """
                    INSERT INTO kontrakt_postacie (kontrakt_id, postac_id, rola_w_kontrakcie)
                    VALUES (%s, %s, %s)
                    """,
                    [kontrakt_id, postac_id, rola],
                )
                conn.commit()
                flash("Przypisano postać do kontraktu.")
            except Exception:
                conn.rollback()
                flash("Nie udało się przypisać postaci (być może jest już przypisana do tego kontraktu).")

            return redirect(url_for("kontrakt_szczegoly", kontrakt_id=kontrakt_id))

        kontrakt = conn.execute(
            """
            SELECT
                k.id,
                k.tytul,
                k.typ_kontraktu,
                d.nazwa AS dzielnica_nazwa,
                d.poziom_zagrozenia,
                k.stawka_eurodolary,
                k.status
            FROM kontrakty k
            JOIN dzielnice d ON k.dzielnica_id = d.id
            WHERE k.id = %s
            """,
            [kontrakt_id],
        ).fetchone()

        if kontrakt is None:
            flash("Nie znaleziono takiego kontraktu.")
            return redirect(url_for("kontrakty"))

        # JOIN łączy tabelę łączącą z postaciami, żeby pokazać nazwy zamiast samych ID
        przypisane = conn.execute(
            """
            SELECT
                p.id AS postac_id,
                p.nazwa,
                p.specjalizacja,
                kp.rola_w_kontrakcie
            FROM kontrakt_postacie kp
            JOIN postacie p ON kp.postac_id = p.id
            WHERE kp.kontrakt_id = %s
            ORDER BY p.nazwa ASC
            """,
            [kontrakt_id],
        ).fetchall()

        postacie_lista = conn.execute(
            "SELECT id, nazwa FROM postacie ORDER BY nazwa ASC"
        ).fetchall()

        return render_template(
            "kontrakt_szczegoly.html",
            kontrakt=kontrakt,
            przypisane=przypisane,
            postacie=postacie_lista,
        )
    finally:
        conn.close()


@app.route("/kontrakty/<int:kontrakt_id>/usun/<int:postac_id>", methods=["POST"])
def kontrakt_postac_usun(kontrakt_id, postac_id):
    conn = get_connection()
    try:
        # Usuwa tylko powiązanie w tabeli łączącej, nie samą postać ani kontrakt
        cur = conn.execute(
            """
            DELETE FROM kontrakt_postacie
            WHERE kontrakt_id = %s AND postac_id = %s
            """,
            [kontrakt_id, postac_id],
        )
        if cur.rowcount == 0:
            conn.rollback()
            flash("Nie znaleziono takiego przypisania.")
            return redirect(url_for("kontrakt_szczegoly", kontrakt_id=kontrakt_id))

        conn.commit()
        flash("Usunięto przypisanie postaci z kontraktu.")
    except Exception:
        conn.rollback()
        flash("Nie udało się usunąć przypisania.")
    finally:
        conn.close()

    return redirect(url_for("kontrakt_szczegoly", kontrakt_id=kontrakt_id))


@app.route("/zestawienia")
def zestawienia():
    conn = get_connection()
    try:
        # LEFT JOIN + GROUP BY zachowuje dzielnice bez kontraktów (zamiast je gubić)
        kontrakty_dzielnice = conn.execute(
            """
            SELECT
                d.nazwa AS dzielnica,
                d.poziom_zagrozenia,
                COUNT(k.id) AS liczba_kontraktow,
                COALESCE(SUM(k.stawka_eurodolary), 0) AS suma_stawek,
                COALESCE(AVG(k.stawka_eurodolary), 0) AS srednia_stawka
            FROM dzielnice d
            LEFT JOIN kontrakty k ON k.dzielnica_id = d.id
            GROUP BY d.id, d.nazwa, d.poziom_zagrozenia
            ORDER BY liczba_kontraktow DESC, d.nazwa ASC
            """
        ).fetchall()

        postacie_frakcje = conn.execute(
            """
            SELECT
                f.nazwa AS frakcja,
                f.status,
                COUNT(p.id) AS liczba_postaci,
                COALESCE(ROUND(AVG(p.reputacja), 1), 0) AS srednia_reputacja
            FROM frakcje f
            LEFT JOIN postacie p ON p.frakcja_id = f.id
            GROUP BY f.id, f.nazwa, f.status
            ORDER BY liczba_postaci DESC, f.nazwa ASC
            """
        ).fetchall()
    finally:
        conn.close()

    return render_template(
        "zestawienia.html",
        kontrakty_dzielnice=kontrakty_dzielnice,
        postacie_frakcje=postacie_frakcje,
    )


if __name__ == "__main__":
    app.run(debug=True)