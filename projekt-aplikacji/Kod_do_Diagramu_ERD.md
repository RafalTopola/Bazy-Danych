// Tabela frakcje 
Table frakcje {
id integer [primary key]
nazwa varchar
typ_frakcji varchar
poziom_wplywow integer
status varchar
}


// Tabela dzielnice
Table dzielnice {
id integer [primary key]
nazwa varchar 
poziom_zagrozenia integer
}


// Tabela postacie
Table postacie {
id integer [primary key]
nazwa varchar
specjalizacja varchar
frakcja_id integer 
reputacja integer
}


// Tabela kontrakty
Table kontrakty {
id integer [primary key]
tytul varchar
typ_kontraktu varchar
dzielnica_id integer
stawka_eurodolary numeric
status varchar
}


// Tabela kontrakt_postacie
Table kontrakt_postacie {
kontrakt_id integer
postac_id integer
rola_w_kontrakcie varchar

  indexes {
    (kontrakt_id, postac_id) [pk]
  }
}


// Relacje (FK)
Ref: postacie.frakcja_id > frakcje.id
Ref: kontrakty.dzielnica_id > dzielnice.id
Ref: kontrakt_postacie.kontrakt_id > kontrakty.id
Ref: kontrakt_postacie.postac_id > postacie.id