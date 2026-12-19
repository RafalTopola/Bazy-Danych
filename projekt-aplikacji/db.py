import os
from dotenv import load_dotenv
import pg8000.dbapi

load_dotenv()


def get_connection():
    conn = pg8000.dbapi.connect(
        host=os.getenv("DB_HOST", "127.0.0.1"),
        port=int(os.getenv("DB_PORT", "5432")),
        database=os.getenv("DB_NAME", "cwiczenia"),
        user=os.getenv("DB_USER", "student"),
        password=os.getenv("DB_PASSWORD", ""),
    )
    return DictConnection(conn)


class DictCursor:
    def __init__(self, cursor):
        self._cursor = cursor

    def execute(self, sql, params=None):
        if params is None:
            self._cursor.execute(sql)
        else:
            self._cursor.execute(sql, params)
        return self

    def fetchone(self):
        row = self._cursor.fetchone()
        if row is None or self._cursor.description is None:
            return row
        cols = [col[0] for col in self._cursor.description]
        return dict(zip(cols, row))

    def fetchall(self):
        rows = self._cursor.fetchall()
        if self._cursor.description is None:
            return rows
        cols = [col[0] for col in self._cursor.description]
        return [dict(zip(cols, r)) for r in rows]

    def __getattr__(self, name):
        return getattr(self._cursor, name)


class DictConnection:
    def __init__(self, conn):
        self._conn = conn

    def execute(self, sql, params=None):
        cur = self._conn.cursor()
        return DictCursor(cur).execute(sql, params)

    def cursor(self):
        return DictCursor(self._conn.cursor())

    def commit(self):
        return self._conn.commit()

    def close(self):
        return self._conn.close()

    def __getattr__(self, name):
        return getattr(self._conn, name)