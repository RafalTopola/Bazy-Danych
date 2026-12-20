from flask import Flask, render_template, request
from db import get_connection

app = Flask(__name__)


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

    order_column = SORT_POSTACIE.get(sort_key, "p.id")
    order_direction = "DESC" if direction == "desc" else "ASC"

    where_sql = ""
    params = []
    if q:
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


if __name__ == "__main__":
    app.run(debug=True)