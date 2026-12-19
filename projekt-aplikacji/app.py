from flask import Flask, render_template
from db import get_connection

app = Flask(__name__)


@app.route("/")
def index():
    return render_template("index.html")


@app.route("/postacie")
def postacie():
    conn = get_connection()
    try:
        rows = conn.execute(
            """
            SELECT
                p.id,
                p.nazwa,
                p.specjalizacja,
                p.reputacja,
                f.nazwa AS frakcja
            FROM postacie p
            JOIN frakcje f ON p.frakcja_id = f.id
            ORDER BY p.id
            """
        ).fetchall()
    finally:
        conn.close()

    return render_template("postacie.html", postacie=rows)


if __name__ == "__main__":
    app.run(debug=True)