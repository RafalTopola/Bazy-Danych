-- Tabela frakcje
CREATE TABLE frakcje (
id SERIAL PRIMARY KEY,
nazwa VARCHAR(100) NOT NULL UNIQUE,
typ_frakcji VARCHAR(100) NOT NULL,
poziom_wplywow INTEGER NOT NULL CHECK (poziom_wplywow BETWEEN 0 AND 100),
status VARCHAR(30) NOT NULL DEFAULT 'aktywna' CHECK (status IN ('aktywna', 'upadla'))
);


-- Tabela dzielnice
CREATE TABLE dzielnice (
id SERIAL PRIMARY KEY,
nazwa VARCHAR(100) NOT NULL UNIQUE,
poziom_zagrozenia INTEGER NOT NULL CHECK (poziom_zagrozenia BETWEEN 0 AND 10)
);


-- Tabela postacie
CREATE TABLE postacie (
id SERIAL PRIMARY KEY,
nazwa VARCHAR(100) NOT NULL UNIQUE,
specjalizacja VARCHAR(100) NOT NULL,
frakcja_id INTEGER NOT NULL REFERENCES frakcje(id),
reputacja INTEGER NOT NULL CHECK (reputacja BETWEEN 0 AND 50)
);


-- Tabela kontrakty
CREATE TABLE kontrakty (
id SERIAL PRIMARY KEY,
tytul VARCHAR(100) NOT NULL UNIQUE,
typ_kontraktu VARCHAR(100) NOT NULL,
dzielnica_id INTEGER NOT NULL REFERENCES dzielnice(id),
stawka_eurodolary NUMERIC(10, 2) NOT NULL CHECK (stawka_eurodolary >= 0),
status VARCHAR(30) NOT NULL DEFAULT 'otwarty' CHECK (status IN ('otwarty', 'w_trakcie', 'zamkniety'))
);


-- Tabela kontrakt_postacie
CREATE TABLE kontrakt_postacie (
kontrakt_id INTEGER NOT NULL REFERENCES kontrakty(id) ON DELETE CASCADE,
postac_id INTEGER NOT NULL REFERENCES postacie(id) ON DELETE CASCADE,
rola_w_kontrakcie VARCHAR(100) NOT NULL,
PRIMARY KEY (kontrakt_id, postac_id)
);