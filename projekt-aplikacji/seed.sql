-- Dane dla tabeli frakcje
INSERT INTO frakcje (nazwa, typ_frakcji, poziom_wplywow, status) VALUES
    -- Megakorporacje
    ('Arasaka', 'korporacja', 95, 'aktywna'),
    ('Militech', 'korporacja', 90, 'aktywna'),
    ('Kang Tao', 'korporacja', 70, 'aktywna'),
    ('Biotechnica', 'korporacja', 65, 'aktywna'),
    ('Night Corp', 'korporacja', 60, 'aktywna'),
    ('Trauma Team International', 'korporacja', 75, 'aktywna'),
    ('NetWatch', 'korporacja', 80, 'aktywna'),
    ('Petrochem', 'korporacja', 70, 'aktywna'),

    -- Służby i organizacje państwowe
    ('NCPD', 'sluzby', 60, 'aktywna'),
    ('MaxTac', 'sluzby', 75, 'aktywna'),
    ('FIA', 'sluzby', 70, 'aktywna'),

    -- Prywatne armie i najemnicy / Fixerzy
    ('Barghest', 'najemnicy', 70, 'aktywna'),
    ('Afterlife', 'fixerzy', 75, 'aktywna'),

    -- Gangi uliczne
    ('Maelstrom', 'gang', 55, 'aktywna'),
    ('Tyger Claws', 'gang', 65, 'aktywna'),
    ('Valentinos', 'gang', 60, 'aktywna'),
    ('6th Street', 'gang', 55, 'aktywna'),
    ('The Mox', 'gang', 25, 'aktywna'),
    ('Animals', 'gang', 45, 'aktywna'),
    ('Voodoo Boys', 'gang', 50, 'aktywna'),
    ('Scavengers', 'gang', 35, 'aktywna'),

    -- Nomadowie
    ('Aldecaldos', 'nomadowie', 45, 'aktywna'),
    ('Wraiths', 'nomadowie', 35, 'aktywna'),
    ('Bakkers', 'nomadowie', 5, 'upadla'),

    -- Byt sieciowy / Blackwall
    ('Dzikie SI', 'si_blackwall', 50, 'aktywna'),

    -- Zwykli cywile
    ('Cywil', 'mieszkaniec', 5, 'aktywna');

-- Dane dla tabeli dzielnice
INSERT INTO dzielnice (nazwa, poziom_zagrozenia) VALUES
    -- Główne dzielnice Night City
    ('City Center', 3),
    ('Westbrook', 4),
    ('Heywood', 5),
    ('Santo Domingo', 6),
    ('Watson', 6),
    ('Pacifica', 9),

    -- Tereny pozamiejskie i strefa z dodatku Phantom Liberty
    ('Badlands', 7),
    ('Dogtown', 10);


-- Dane dla tabeli postacie 
INSERT INTO postacie (nazwa, specjalizacja, frakcja_id, reputacja) VALUES
    -- Postacie główne
    ('V', 'najemnik', (SELECT id FROM frakcje WHERE nazwa = 'Afterlife'), 42),
    ('Johnny Silverhand', 'rockerboy', (SELECT id FROM frakcje WHERE nazwa = 'Afterlife'), 45),
    
    -- Fixerzy 
    ('Rogue Amendiares', 'fixer', (SELECT id FROM frakcje WHERE nazwa = 'Afterlife'), 47),
    ('Dexter DeShawn', 'fixer', (SELECT id FROM frakcje WHERE nazwa = 'Afterlife'), 22),
    ('Wakako Okada', 'fixer', (SELECT id FROM frakcje WHERE nazwa = 'Tyger Claws'), 41),
    ('Mr. Hands', 'fixer', (SELECT id FROM frakcje WHERE nazwa = 'Afterlife'), 39),
    ('Dino Dinovic', 'fixer', (SELECT id FROM frakcje WHERE nazwa = 'Afterlife'), 33),
    ('Padre (Sebastian Ibarra)', 'fixer', (SELECT id FROM frakcje WHERE nazwa = 'Valentinos'), 36),
    ('Regina Jones', 'fixer', (SELECT id FROM frakcje WHERE nazwa = 'Afterlife'), 35),
    ('El Capitán (Muamar Reyes)', 'fixer', (SELECT id FROM frakcje WHERE nazwa = 'Afterlife'), 34),
    ('Dakota Smith', 'fixer', (SELECT id FROM frakcje WHERE nazwa = 'Afterlife'), 36),

    -- Gangi i nomadowie
    ('Jackie Welles', 'najemnik', (SELECT id FROM frakcje WHERE nazwa = 'Valentinos'), 28),
    ('Judy Alvarez', 'technik', (SELECT id FROM frakcje WHERE nazwa = 'The Mox'), 24),
    ('Panam Palmer', 'nomad', (SELECT id FROM frakcje WHERE nazwa = 'Aldecaldos'), 29),
    ('Saul Brighton', 'dowodca', (SELECT id FROM frakcje WHERE nazwa = 'Aldecaldos'), 33),
    ('Skorpion', 'nomad', (SELECT id FROM frakcje WHERE nazwa = 'Aldecaldos'), 27),
    ('Mitch Anderson', 'nomad', (SELECT id FROM frakcje WHERE nazwa = 'Aldecaldos'), 26),
    ('Brigitte', 'netrunner', (SELECT id FROM frakcje WHERE nazwa = 'Voodoo Boys'), 35),
    ('Placide', 'netrunner', (SELECT id FROM frakcje WHERE nazwa = 'Voodoo Boys'), 26),
    ('Royce', 'dowodca', (SELECT id FROM frakcje WHERE nazwa = 'Maelstrom'), 25),
    ('Slide', 'netrunner', (SELECT id FROM frakcje WHERE nazwa = 'Voodoo Boys'), 31),
    ('Maiko Maeda', 'zarzadca', (SELECT id FROM frakcje WHERE nazwa = 'Tyger Claws'), 23),

    -- Korporacje, służby i struktury militarne
    ('Meredith Stout', 'korposzczur', (SELECT id FROM frakcje WHERE nazwa = 'Militech'), 31),
    ('Goro Takemura', 'ochroniarz', (SELECT id FROM frakcje WHERE nazwa = 'Arasaka'), 38),
    ('Saburo Arasaka', 'korposzczur', (SELECT id FROM frakcje WHERE nazwa = 'Arasaka'), 50),
    ('Yorinobu Arasaka', 'korposzczur', (SELECT id FROM frakcje WHERE nazwa = 'Arasaka'), 40),
    ('Hanako Arasaka', 'korposzczur', (SELECT id FROM frakcje WHERE nazwa = 'Arasaka'), 47),
    ('Anders Hellman', 'korposzczur', (SELECT id FROM frakcje WHERE nazwa = 'Kang Tao'), 37),
    ('Adam Smasher', 'zabojca', (SELECT id FROM frakcje WHERE nazwa = 'Arasaka'), 48),
    ('River Ward', 'detektyw', (SELECT id FROM frakcje WHERE nazwa = 'NCPD'), 27),
    ('Detektyw Han', 'detektyw', (SELECT id FROM frakcje WHERE nazwa = 'NCPD'), 24),
    ('Rosalind Myers', 'polityk', (SELECT id FROM frakcje WHERE nazwa = 'FIA'), 46),
    ('Solomon Reed', 'agent_fia', (SELECT id FROM frakcje WHERE nazwa = 'FIA'), 43),
    ('Songbird (So Mi)', 'netrunner', (SELECT id FROM frakcje WHERE nazwa = 'FIA'), 42),
    ('Alex', 'agent_fia', (SELECT id FROM frakcje WHERE nazwa = 'FIA'), 33),
    ('Kurt Hansen', 'dowodca', (SELECT id FROM frakcje WHERE nazwa = 'Barghest'), 41),
    ('Sandayu Oda', 'ochroniarz', (SELECT id FROM frakcje WHERE nazwa = 'Arasaka'), 37),

    -- Polityka i wybory w Night City
    ('Jefferson Peralez', 'polityk', (SELECT id FROM frakcje WHERE nazwa = 'Cywil'), 31),
    ('Elizabeth Peralez', 'polityk', (SELECT id FROM frakcje WHERE nazwa = 'Cywil'), 30),

    -- Inne postacie
    ('T-Bug', 'netrunner', (SELECT id FROM frakcje WHERE nazwa = 'Afterlife'), 32),
    ('Viktor Vektor', 'rippersdoc', (SELECT id FROM frakcje WHERE nazwa = 'Cywil'), 34),
    ('Misty Olszewski', 'wsparcie', (SELECT id FROM frakcje WHERE nazwa = 'Cywil'), 18),
    ('Kerry Eurodyne', 'rockerboy', (SELECT id FROM frakcje WHERE nazwa = 'Cywil'), 40),
    ('Evelyn Parker', 'posrednik', (SELECT id FROM frakcje WHERE nazwa = 'Cywil'), 26),
    ('Nancy Hartley', 'dziennikarz', (SELECT id FROM frakcje WHERE nazwa = 'Cywil'), 28),
    ('Henry Kusama', 'muzyk', (SELECT id FROM frakcje WHERE nazwa = 'Cywil'), 22),
    ('Denny', 'muzyk', (SELECT id FROM frakcje WHERE nazwa = 'Cywil'), 23),
    ('Sandra Dorsett', 'netrunner', (SELECT id FROM frakcje WHERE nazwa = 'Cywil'), 21),
    
    -- Byt sieciowy / Blackwall
    ('Alt Cunningham', 'netrunner', (SELECT id FROM frakcje WHERE nazwa = 'Dzikie SI'), 48),
    ('Mr. Blue Eyes', 'tajemniczy_posrednik', (SELECT id FROM frakcje WHERE nazwa = 'Dzikie SI'), 46);


-- Dane dla tabeli kontrakty 
INSERT INTO kontrakty (tytul, typ_kontraktu, dzielnica_id, stawka_eurodolary, status) VALUES
    -- WATSON 
    ('Ostatnia taka robota', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 12000.00, 'zamkniety'),
    ('Pickup', 'napad', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 18000.00, 'zamkniety'),
    ('Zlecenie na potwora', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 14500.00, 'w_trakcie'),
    ('Oko za oko', 'zabojstwo', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 13000.00, 'otwarty'),
    ('Czarna owca', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 16000.00, 'zamkniety'),
    ('Ryzykowny interes', 'przemyt', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 15500.00, 'otwarty'),
    ('Śpiący w żelazie', 'kradziez', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 17500.00, 'w_trakcie'),
    ('Krew i żelastwo', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 19000.00, 'otwarty'),
    ('Cicha noc w Kabuki', 'podlozenie_pluskwy', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 14000.00, 'zamkniety'),
    ('Błąd w systemie', 'sabotaz', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 21000.00, 'otwarty'),
    ('Bez litości dla zdrajców', 'zabojstwo', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 22500.00, 'otwarty'),
    ('Nagrania z mroku', 'wywiad', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 16500.00, 'zamkniety'),
    ('Dług wobec rippera', 'ochrona', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 12500.00, 'w_trakcie'),
    ('Nocny patrol na Northside', 'ochrona', (SELECT id FROM dzielnice WHERE nazwa = 'Watson'), 15000.00, 'otwarty'),

    -- CITY CENTER 
    ('Skok na głęboką wodę', 'napad', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 85000.00, 'zamkniety'),
    ('Śnij dalej', 'wywiad', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 42000.00, 'w_trakcie'),
    ('Wielki sen', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 55000.00, 'otwarty'),
    ('Archiwum w szklanej wieży', 'kradziez', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 38000.00, 'otwarty'),
    ('Czysty interes korporacyjny', 'podlozenie_pluskwy', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 45000.00, 'zamkniety'),
    ('Podwójne dno w Downtown', 'wywiad', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 39500.00, 'otwarty'),
    ('Protokół czarnej skrzynki', 'kradziez', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 48000.00, 'w_trakcie'),
    ('Cień nad korporacją', 'sabotaz', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 36000.00, 'otwarty'),
    ('Odbicie akt zastrzeżonych', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 33000.00, 'zamkniety'),
    ('Milczący świadek z Corpo Plaza', 'ochrona', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 41000.00, 'otwarty'),
    ('Zakłócenie sygnału zarządu', 'sabotaz', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 44000.00, 'otwarty'),
    ('Złota klatka', 'zabojstwo', (SELECT id FROM dzielnice WHERE nazwa = 'City Center'), 51000.00, 'w_trakcie'),

    -- WESTBROOK 
    ('Anihilacja', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 36000.00, 'otwarty'),
    ('Sturm Und Drang', 'ochrona', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 28000.00, 'otwarty'),
    ('Neonowy dym w Japantown', 'wywiad', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 24000.00, 'zamkniety'),
    ('Cena lojalności', 'zabojstwo', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 29500.00, 'otwarty'),
    ('Ostatni taniec w Chmurach', 'podlozenie_pluskwy', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 32000.00, 'w_trakcie'),
    ('Ostrze w jedwabiu', 'zabojstwo', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 27500.00, 'otwarty'),
    ('Zaginiony kurier z North Oak', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 35000.00, 'otwarty'),
    ('Gwiazda wieczoru', 'ochrona', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 31000.00, 'zamkniety'),
    ('Głosy zza sceny', 'kradziez', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 25500.00, 'otwarty'),
    ('Cicha ewakuacja z willi', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 37000.00, 'otwarty'),
    ('Porachunki w dzielnicy luksusu', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 34500.00, 'zamkniety'),
    ('Podwójna stawka Wakako', 'przemyt', (SELECT id FROM dzielnice WHERE nazwa = 'Westbrook'), 29000.00, 'w_trakcie'),

    -- HEYWOOD 
    ('Stróże bezprawia', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 31000.00, 'zamkniety'),
    ('Dajcie mi głowę Gustavo Orty', 'zabojstwo', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 22000.00, 'otwarty'),
    ('Honor ulicy w Glen', 'ochrona', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 20500.00, 'otwarty'),
    ('Dług krwi w Wellsprings', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 24500.00, 'w_trakcie'),
    ('Czarny rynek na Vista del Rey', 'przemyt', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 21500.00, 'otwarty'),
    ('Cień odznaki', 'wywiad', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 27000.00, 'zamkniety'),
    ('Przesyłka bez adresu', 'przemyt', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 19500.00, 'otwarty'),
    ('Pogrzeb i nowy początek', 'ochrona', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 26000.00, 'zamkniety'),
    ('Ostatnia rozmowa z bratem', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 18500.00, 'otwarty'),
    ('Ochrona konwoju w Heywood', 'ochrona', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 23500.00, 'otwarty'),
    ('Zerwane połączenie w strefie', 'podlozenie_pluskwy', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 22500.00, 'w_trakcie'),
    ('Wyrok bez procesu', 'zabojstwo', (SELECT id FROM dzielnice WHERE nazwa = 'Heywood'), 28500.00, 'otwarty'),

    -- SANTO DOMINGO 
    ('Wyścig po władzę', 'napad', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 26000.00, 'otwarty'),
    ('Zemsta związkowców', 'sabotaz', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 34000.00, 'otwarty'),
    ('Rdza i dym w Arroyo', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 23000.00, 'zamkniety'),
    ('Zaginiony ładunek w Rancho Coronado', 'kradziez', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 25000.00, 'otwarty'),
    ('Sabotaż turbiny przemysłowej', 'sabotaz', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 31500.00, 'w_trakcie'),
    ('Nocny przejazd przez estakadę', 'przemyt', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 27500.00, 'otwarty'),
    ('Dług w fabryce stali', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 24000.00, 'otwarty'),
    ('Człowiek, który wiedział za dużo', 'zabojstwo', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 29000.00, 'zamkniety'),
    ('Cicha zmiana w magazynie', 'podlozenie_pluskwy', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 21000.00, 'otwarty'),
    ('Przejęcie wozu opancerzonego', 'napad', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 36500.00, 'otwarty'),
    ('Odbicie inżyniera z zakładu', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 30500.00, 'w_trakcie'),
    ('Wyłączenie monitoringu w Arroyo', 'sabotaz', (SELECT id FROM dzielnice WHERE nazwa = 'Santo Domingo'), 22000.00, 'zamkniety'),

    -- PACIFICA 
    ('Przejście', 'wywiad', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 60000.00, 'zamkniety'),
    ('Szept zza Blackwallu', 'kradziez', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 52000.00, 'w_trakcie'),
    ('Ruiny dawnego kurortu', 'wywiad', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 34000.00, 'otwarty'),
    ('Martwa strefa przy molo', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 28000.00, 'otwarty'),
    ('Kradzież rdzenia sieciowego', 'kradziez', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 46000.00, 'zamkniety'),
    ('Cisza nad oceanem', 'podlozenie_pluskwy', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 31000.00, 'otwarty'),
    ('Przechwycenie kuriera w Pacifica', 'napad', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 33500.00, 'w_trakcie'),
    ('Włamanie do bunkra netrunnerów', 'sabotaz', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 49000.00, 'otwarty'),
    ('Ostatni sygnał w sieci', 'wywiad', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 41000.00, 'otwarty'),
    ('Zapomniana baza danych', 'kradziez', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 37500.00, 'zamkniety'),
    ('Ryzyko w kwarantannie', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 35000.00, 'otwarty'),
    ('Echo starego kodu', 'podlozenie_pluskwy', (SELECT id FROM dzielnice WHERE nazwa = 'Pacifica'), 43000.00, 'w_trakcie'),

    -- BADLANDS 
    ('Pasażer', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 38000.00, 'w_trakcie'),
    ('Kto sieje wiatr', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 32000.00, 'otwarty'),
    ('Konwój przez kanion', 'ochrona', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 35500.00, 'zamkniety'),
    ('Przemyt na granicy pustkowi', 'przemyt', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 27500.00, 'otwarty'),
    ('Odbicie wozu z rąk Wraiths', 'napad', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 31000.00, 'otwarty'),
    ('Sygnał z opuszczonej farmy', 'wywiad', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 24500.00, 'w_trakcie'),
    ('Eskorta przez burzę piaskową', 'ochrona', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 33000.00, 'zamkniety'),
    ('Czujniki na obrzeżach miasta', 'podlozenie_pluskwy', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 22000.00, 'otwarty'),
    ('Nocny rajd ciężarówek', 'napad', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 36000.00, 'otwarty'),
    ('Zaginiony patrol klanu', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 29500.00, 'otwarty'),
    ('Paliwo z odzysku', 'kradziez', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 25500.00, 'w_trakcie'),
    ('Wschód słońca nad wysypiskiem', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 21000.00, 'zamkniety'),
    ('Przesyłka dla Dakoty', 'przemyt', (SELECT id FROM dzielnice WHERE nazwa = 'Badlands'), 28500.00, 'otwarty'),

    -- DOGTOWN 
    ('Ostatni lot', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 95000.00, 'zamkniety'),
    ('Spadek po Sliderze', 'kradziez', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 78000.00, 'w_trakcie'),
    ('Święci z Dogtown', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 64000.00, 'otwarty'),
    ('Cień nad stadionem', 'wywiad', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 58000.00, 'otwarty'),
    ('Czarny rynek w strefie zamkniętej', 'przemyt', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 54000.00, 'zamkniety'),
    ('Przechwycenie zrzutu zaopatrzenia', 'napad', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 49000.00, 'otwarty'),
    ('Wtyczka w szeregach Barghest', 'podlozenie_pluskwy', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 61000.00, 'w_trakcie'),
    ('Ucieczka z bunkra w Dogtown', 'odbicie', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 67000.00, 'otwarty'),
    ('Złota ręka Mr. Handsa', 'zabojstwo', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 55000.00, 'zamkniety'),
    ('Wywiad w ruinach wieżowca', 'wywiad', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 52500.00, 'otwarty'),
    ('Cena wolności w strefie', 'ochrona', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 63000.00, 'w_trakcie'),
    ('Nocna zmiana w porcie lotniczym', 'sabotaz', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 59000.00, 'otwarty'),
    ('Ostatni rozkaz w Dogtown', 'eliminacja', (SELECT id FROM dzielnice WHERE nazwa = 'Dogtown'), 71000.00, 'otwarty');


-- Dane dla tabeli łącznikowej kontrakt_postacie (wszystkie 100 kontraktów; wyłącznie postacie z tabeli postacie)
INSERT INTO kontrakt_postacie (kontrakt_id, postac_id, rola_w_kontrakcie) VALUES
    -- WATSON 
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatnia taka robota'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatnia taka robota'), (SELECT id FROM postacie WHERE nazwa = 'Jackie Welles'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatnia taka robota'), (SELECT id FROM postacie WHERE nazwa = 'T-Bug'), 'wsparcie_techniczne'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatnia taka robota'), (SELECT id FROM postacie WHERE nazwa = 'Sandra Dorsett'), 'cel'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Pickup'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Pickup'), (SELECT id FROM postacie WHERE nazwa = 'Jackie Welles'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Pickup'), (SELECT id FROM postacie WHERE nazwa = 'Dexter DeShawn'), 'zleceniodawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Pickup'), (SELECT id FROM postacie WHERE nazwa = 'Meredith Stout'), 'kontakt'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Pickup'), (SELECT id FROM postacie WHERE nazwa = 'Royce'), 'przeciwnik'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Zlecenie na potwora'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Zlecenie na potwora'), (SELECT id FROM postacie WHERE nazwa = 'Regina Jones'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Oko za oko'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Oko za oko'), (SELECT id FROM postacie WHERE nazwa = 'Regina Jones'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Czarna owca'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Czarna owca'), (SELECT id FROM postacie WHERE nazwa = 'Regina Jones'), 'zleceniodawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Czarna owca'), (SELECT id FROM postacie WHERE nazwa = 'Royce'), 'przeciwnik'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Ryzykowny interes'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ryzykowny interes'), (SELECT id FROM postacie WHERE nazwa = 'Dexter DeShawn'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Śpiący w żelazie'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Śpiący w żelazie'), (SELECT id FROM postacie WHERE nazwa = 'T-Bug'), 'wsparcie_techniczne'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Krew i żelastwo'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Krew i żelastwo'), (SELECT id FROM postacie WHERE nazwa = 'Jackie Welles'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Krew i żelastwo'), (SELECT id FROM postacie WHERE nazwa = 'Royce'), 'przeciwnik'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Cicha noc w Kabuki'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cicha noc w Kabuki'), (SELECT id FROM postacie WHERE nazwa = 'Judy Alvarez'), 'wsparcie_techniczne'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Błąd w systemie'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Błąd w systemie'), (SELECT id FROM postacie WHERE nazwa = 'T-Bug'), 'wsparcie_techniczne'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Błąd w systemie'), (SELECT id FROM postacie WHERE nazwa = 'Regina Jones'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Bez litości dla zdrajców'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Bez litości dla zdrajców'), (SELECT id FROM postacie WHERE nazwa = 'Dexter DeShawn'), 'cel'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Nagrania z mroku'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Nagrania z mroku'), (SELECT id FROM postacie WHERE nazwa = 'Sandra Dorsett'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Dług wobec rippera'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Dług wobec rippera'), (SELECT id FROM postacie WHERE nazwa = 'Viktor Vektor'), 'zleceniodawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Dług wobec rippera'), (SELECT id FROM postacie WHERE nazwa = 'Misty Olszewski'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Nocny patrol na Northside'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Nocny patrol na Northside'), (SELECT id FROM postacie WHERE nazwa = 'River Ward'), 'wsparcie'),

    -- CITY CENTER 
    ((SELECT id FROM kontrakty WHERE tytul = 'Skok na głęboką wodę'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Skok na głęboką wodę'), (SELECT id FROM postacie WHERE nazwa = 'Jackie Welles'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Skok na głęboką wodę'), (SELECT id FROM postacie WHERE nazwa = 'T-Bug'), 'wsparcie_techniczne'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Skok na głęboką wodę'), (SELECT id FROM postacie WHERE nazwa = 'Evelyn Parker'), 'zleceniodawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Skok na głęboką wodę'), (SELECT id FROM postacie WHERE nazwa = 'Saburo Arasaka'), 'cel'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Skok na głęboką wodę'), (SELECT id FROM postacie WHERE nazwa = 'Yorinobu Arasaka'), 'przeciwnik'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Skok na głęboką wodę'), (SELECT id FROM postacie WHERE nazwa = 'Adam Smasher'), 'przeciwnik'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Śnij dalej'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Śnij dalej'), (SELECT id FROM postacie WHERE nazwa = 'Jefferson Peralez'), 'zleceniodawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Śnij dalej'), (SELECT id FROM postacie WHERE nazwa = 'Elizabeth Peralez'), 'kontakt'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Śnij dalej'), (SELECT id FROM postacie WHERE nazwa = 'Mr. Blue Eyes'), 'tajemniczy_zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Wielki sen'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Wielki sen'), (SELECT id FROM postacie WHERE nazwa = 'Goro Takemura'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Wielki sen'), (SELECT id FROM postacie WHERE nazwa = 'Anders Hellman'), 'cel'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Archiwum w szklanej wieży'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Archiwum w szklanej wieży'), (SELECT id FROM postacie WHERE nazwa = 'Hanako Arasaka'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Czysty interes korporacyjny'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Czysty interes korporacyjny'), (SELECT id FROM postacie WHERE nazwa = 'Meredith Stout'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Podwójne dno w Downtown'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Podwójne dno w Downtown'), (SELECT id FROM postacie WHERE nazwa = 'Goro Takemura'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Podwójne dno w Downtown'), (SELECT id FROM postacie WHERE nazwa = 'Sandayu Oda'), 'przeciwnik'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Protokół czarnej skrzynki'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Protokół czarnej skrzynki'), (SELECT id FROM postacie WHERE nazwa = 'Johnny Silverhand'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Cień nad korporacją'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cień nad korporacją'), (SELECT id FROM postacie WHERE nazwa = 'Nancy Hartley'), 'kontakt'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Odbicie akt zastrzeżonych'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Odbicie akt zastrzeżonych'), (SELECT id FROM postacie WHERE nazwa = 'Rogue Amendiares'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Milczący świadek z Corpo Plaza'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Milczący świadek z Corpo Plaza'), (SELECT id FROM postacie WHERE nazwa = 'Elizabeth Peralez'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Zakłócenie sygnału zarządu'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Zakłócenie sygnału zarządu'), (SELECT id FROM postacie WHERE nazwa = 'Alt Cunningham'), 'wsparcie_techniczne'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Złota klatka'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Złota klatka'), (SELECT id FROM postacie WHERE nazwa = 'Yorinobu Arasaka'), 'cel'),

    -- WESTBROOK 
    ((SELECT id FROM kontrakty WHERE tytul = 'Anihilacja'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Anihilacja'), (SELECT id FROM postacie WHERE nazwa = 'Judy Alvarez'), 'wsparcie_techniczne'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Anihilacja'), (SELECT id FROM postacie WHERE nazwa = 'Maiko Maeda'), 'kontakt'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Sturm Und Drang'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Sturm Und Drang'), (SELECT id FROM postacie WHERE nazwa = 'Kerry Eurodyne'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Neonowy dym w Japantown'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Neonowy dym w Japantown'), (SELECT id FROM postacie WHERE nazwa = 'Wakako Okada'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Cena lojalności'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cena lojalności'), (SELECT id FROM postacie WHERE nazwa = 'Maiko Maeda'), 'cel'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatni taniec w Chmurach'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatni taniec w Chmurach'), (SELECT id FROM postacie WHERE nazwa = 'Evelyn Parker'), 'kontakt'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Ostrze w jedwabiu'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostrze w jedwabiu'), (SELECT id FROM postacie WHERE nazwa = 'Sandayu Oda'), 'przeciwnik'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Zaginiony kurier z North Oak'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Zaginiony kurier z North Oak'), (SELECT id FROM postacie WHERE nazwa = 'Wakako Okada'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Gwiazda wieczoru'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Gwiazda wieczoru'), (SELECT id FROM postacie WHERE nazwa = 'Kerry Eurodyne'), 'zleceniodawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Gwiazda wieczoru'), (SELECT id FROM postacie WHERE nazwa = 'Denny'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Głosy zza sceny'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Głosy zza sceny'), (SELECT id FROM postacie WHERE nazwa = 'Henry Kusama'), 'kontakt'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Głosy zza sceny'), (SELECT id FROM postacie WHERE nazwa = 'Nancy Hartley'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Cicha ewakuacja z willi'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cicha ewakuacja z willi'), (SELECT id FROM postacie WHERE nazwa = 'Hanako Arasaka'), 'cel'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cicha ewakuacja z willi'), (SELECT id FROM postacie WHERE nazwa = 'Goro Takemura'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Porachunki w dzielnicy luksusu'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Porachunki w dzielnicy luksusu'), (SELECT id FROM postacie WHERE nazwa = 'Rogue Amendiares'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Podwójna stawka Wakako'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Podwójna stawka Wakako'), (SELECT id FROM postacie WHERE nazwa = 'Wakako Okada'), 'zleceniodawca'),

    -- HEYWOOD 
    ((SELECT id FROM kontrakty WHERE tytul = 'Stróże bezprawia'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Stróże bezprawia'), (SELECT id FROM postacie WHERE nazwa = 'River Ward'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Stróże bezprawia'), (SELECT id FROM postacie WHERE nazwa = 'Detektyw Han'), 'przeciwnik'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Dajcie mi głowę Gustavo Orty'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Dajcie mi głowę Gustavo Orty'), (SELECT id FROM postacie WHERE nazwa = 'Padre (Sebastian Ibarra)'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Honor ulicy w Glen'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Honor ulicy w Glen'), (SELECT id FROM postacie WHERE nazwa = 'Jackie Welles'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Honor ulicy w Glen'), (SELECT id FROM postacie WHERE nazwa = 'Padre (Sebastian Ibarra)'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Dług krwi w Wellsprings'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Dług krwi w Wellsprings'), (SELECT id FROM postacie WHERE nazwa = 'Padre (Sebastian Ibarra)'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Czarny rynek na Vista del Rey'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Czarny rynek na Vista del Rey'), (SELECT id FROM postacie WHERE nazwa = 'Padre (Sebastian Ibarra)'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Cień odznaki'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cień odznaki'), (SELECT id FROM postacie WHERE nazwa = 'River Ward'), 'zleceniodawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cień odznaki'), (SELECT id FROM postacie WHERE nazwa = 'Detektyw Han'), 'kontakt'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Przesyłka bez adresu'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Przesyłka bez adresu'), (SELECT id FROM postacie WHERE nazwa = 'Padre (Sebastian Ibarra)'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Pogrzeb i nowy początek'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Pogrzeb i nowy początek'), (SELECT id FROM postacie WHERE nazwa = 'Misty Olszewski'), 'kontakt'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Pogrzeb i nowy początek'), (SELECT id FROM postacie WHERE nazwa = 'Padre (Sebastian Ibarra)'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatnia rozmowa z bratem'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatnia rozmowa z bratem'), (SELECT id FROM postacie WHERE nazwa = 'River Ward'), 'kontakt'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Ochrona konwoju w Heywood'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ochrona konwoju w Heywood'), (SELECT id FROM postacie WHERE nazwa = 'Padre (Sebastian Ibarra)'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Zerwane połączenie w strefie'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Zerwane połączenie w strefie'), (SELECT id FROM postacie WHERE nazwa = 'Judy Alvarez'), 'wsparcie_techniczne'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Wyrok bez procesu'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Wyrok bez procesu'), (SELECT id FROM postacie WHERE nazwa = 'Padre (Sebastian Ibarra)'), 'zleceniodawca'),

    -- SANTO DOMINGO 
    ((SELECT id FROM kontrakty WHERE tytul = 'Wyścig po władzę'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Wyścig po władzę'), (SELECT id FROM postacie WHERE nazwa = 'El Capitán (Muamar Reyes)'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Zemsta związkowców'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Zemsta związkowców'), (SELECT id FROM postacie WHERE nazwa = 'Dakota Smith'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Rdza i dym w Arroyo'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Rdza i dym w Arroyo'), (SELECT id FROM postacie WHERE nazwa = 'El Capitán (Muamar Reyes)'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Zaginiony ładunek w Rancho Coronado'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Zaginiony ładunek w Rancho Coronado'), (SELECT id FROM postacie WHERE nazwa = 'El Capitán (Muamar Reyes)'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Sabotaż turbiny przemysłowej'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Sabotaż turbiny przemysłowej'), (SELECT id FROM postacie WHERE nazwa = 'Panam Palmer'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Nocny przejazd przez estakadę'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Nocny przejazd przez estakadę'), (SELECT id FROM postacie WHERE nazwa = 'El Capitán (Muamar Reyes)'), 'zleceniodawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Nocny przejazd przez estakadę'), (SELECT id FROM postacie WHERE nazwa = 'Mitch Anderson'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Dług w fabryce stali'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Dług w fabryce stali'), (SELECT id FROM postacie WHERE nazwa = 'El Capitán (Muamar Reyes)'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Człowiek, który wiedział za dużo'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Człowiek, który wiedział za dużo'), (SELECT id FROM postacie WHERE nazwa = 'Anders Hellman'), 'cel'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Cicha zmiana w magazynie'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cicha zmiana w magazynie'), (SELECT id FROM postacie WHERE nazwa = 'El Capitán (Muamar Reyes)'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Przejęcie wozu opancerzonego'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Przejęcie wozu opancerzonego'), (SELECT id FROM postacie WHERE nazwa = 'Panam Palmer'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Przejęcie wozu opancerzonego'), (SELECT id FROM postacie WHERE nazwa = 'Meredith Stout'), 'przeciwnik'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Odbicie inżyniera z zakładu'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Odbicie inżyniera z zakładu'), (SELECT id FROM postacie WHERE nazwa = 'Dakota Smith'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Wyłączenie monitoringu w Arroyo'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Wyłączenie monitoringu w Arroyo'), (SELECT id FROM postacie WHERE nazwa = 'Judy Alvarez'), 'wsparcie_techniczne'),

    -- PACIFICA 
    ((SELECT id FROM kontrakty WHERE tytul = 'Przejście'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Przejście'), (SELECT id FROM postacie WHERE nazwa = 'Johnny Silverhand'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Przejście'), (SELECT id FROM postacie WHERE nazwa = 'Brigitte'), 'zleceniodawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Przejście'), (SELECT id FROM postacie WHERE nazwa = 'Placide'), 'kontakt'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Przejście'), (SELECT id FROM postacie WHERE nazwa = 'Alt Cunningham'), 'cel'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Szept zza Blackwallu'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Szept zza Blackwallu'), (SELECT id FROM postacie WHERE nazwa = 'Alt Cunningham'), 'kontakt'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Szept zza Blackwallu'), (SELECT id FROM postacie WHERE nazwa = 'Brigitte'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Ruiny dawnego kurortu'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ruiny dawnego kurortu'), (SELECT id FROM postacie WHERE nazwa = 'Placide'), 'kontakt'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Martwa strefa przy molo'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Martwa strefa przy molo'), (SELECT id FROM postacie WHERE nazwa = 'Placide'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Kradzież rdzenia sieciowego'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Kradzież rdzenia sieciowego'), (SELECT id FROM postacie WHERE nazwa = 'Brigitte'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Cisza nad oceanem'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cisza nad oceanem'), (SELECT id FROM postacie WHERE nazwa = 'Johnny Silverhand'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Przechwycenie kuriera w Pacifica'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Przechwycenie kuriera w Pacifica'), (SELECT id FROM postacie WHERE nazwa = 'Placide'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Włamanie do bunkra netrunnerów'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Włamanie do bunkra netrunnerów'), (SELECT id FROM postacie WHERE nazwa = 'Brigitte'), 'wsparcie_techniczne'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatni sygnał w sieci'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatni sygnał w sieci'), (SELECT id FROM postacie WHERE nazwa = 'Alt Cunningham'), 'kontakt'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Zapomniana baza danych'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Zapomniana baza danych'), (SELECT id FROM postacie WHERE nazwa = 'Brigitte'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Ryzyko w kwarantannie'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ryzyko w kwarantannie'), (SELECT id FROM postacie WHERE nazwa = 'Placide'), 'kontakt'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Echo starego kodu'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Echo starego kodu'), (SELECT id FROM postacie WHERE nazwa = 'Johnny Silverhand'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Echo starego kodu'), (SELECT id FROM postacie WHERE nazwa = 'Alt Cunningham'), 'cel'),

    -- BADLANDS 
    ((SELECT id FROM kontrakty WHERE tytul = 'Pasażer'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Pasażer'), (SELECT id FROM postacie WHERE nazwa = 'Panam Palmer'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Pasażer'), (SELECT id FROM postacie WHERE nazwa = 'Saul Brighton'), 'kontakt'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Kto sieje wiatr'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Kto sieje wiatr'), (SELECT id FROM postacie WHERE nazwa = 'Skorpion'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Kto sieje wiatr'), (SELECT id FROM postacie WHERE nazwa = 'Mitch Anderson'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Kto sieje wiatr'), (SELECT id FROM postacie WHERE nazwa = 'Panam Palmer'), 'kontakt'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Konwój przez kanion'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Konwój przez kanion'), (SELECT id FROM postacie WHERE nazwa = 'Saul Brighton'), 'zleceniodawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Konwój przez kanion'), (SELECT id FROM postacie WHERE nazwa = 'Mitch Anderson'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Przemyt na granicy pustkowi'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Przemyt na granicy pustkowi'), (SELECT id FROM postacie WHERE nazwa = 'Dakota Smith'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Odbicie wozu z rąk Wraiths'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Odbicie wozu z rąk Wraiths'), (SELECT id FROM postacie WHERE nazwa = 'Panam Palmer'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Sygnał z opuszczonej farmy'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Sygnał z opuszczonej farmy'), (SELECT id FROM postacie WHERE nazwa = 'Dakota Smith'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Eskorta przez burzę piaskową'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Eskorta przez burzę piaskową'), (SELECT id FROM postacie WHERE nazwa = 'Mitch Anderson'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Eskorta przez burzę piaskową'), (SELECT id FROM postacie WHERE nazwa = 'Saul Brighton'), 'kontakt'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Czujniki na obrzeżach miasta'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Czujniki na obrzeżach miasta'), (SELECT id FROM postacie WHERE nazwa = 'Dakota Smith'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Nocny rajd ciężarówek'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Nocny rajd ciężarówek'), (SELECT id FROM postacie WHERE nazwa = 'Panam Palmer'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Nocny rajd ciężarówek'), (SELECT id FROM postacie WHERE nazwa = 'Skorpion'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Zaginiony patrol klanu'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Zaginiony patrol klanu'), (SELECT id FROM postacie WHERE nazwa = 'Saul Brighton'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Paliwo z odzysku'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Paliwo z odzysku'), (SELECT id FROM postacie WHERE nazwa = 'Dakota Smith'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Wschód słońca nad wysypiskiem'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Wschód słońca nad wysypiskiem'), (SELECT id FROM postacie WHERE nazwa = 'Johnny Silverhand'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Przesyłka dla Dakoty'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Przesyłka dla Dakoty'), (SELECT id FROM postacie WHERE nazwa = 'Dakota Smith'), 'zleceniodawca'),

    -- DOGTOWN 
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatni lot'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatni lot'), (SELECT id FROM postacie WHERE nazwa = 'Songbird (So Mi)'), 'kontakt'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatni lot'), (SELECT id FROM postacie WHERE nazwa = 'Rosalind Myers'), 'cel'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatni lot'), (SELECT id FROM postacie WHERE nazwa = 'Solomon Reed'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Spadek po Sliderze'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Spadek po Sliderze'), (SELECT id FROM postacie WHERE nazwa = 'Slide'), 'cel'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Spadek po Sliderze'), (SELECT id FROM postacie WHERE nazwa = 'Alex'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Spadek po Sliderze'), (SELECT id FROM postacie WHERE nazwa = 'Songbird (So Mi)'), 'wsparcie_techniczne'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Święci z Dogtown'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Święci z Dogtown'), (SELECT id FROM postacie WHERE nazwa = 'Mr. Hands'), 'zleceniodawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Święci z Dogtown'), (SELECT id FROM postacie WHERE nazwa = 'Kurt Hansen'), 'przeciwnik'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Cień nad stadionem'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cień nad stadionem'), (SELECT id FROM postacie WHERE nazwa = 'Solomon Reed'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Czarny rynek w strefie zamkniętej'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Czarny rynek w strefie zamkniętej'), (SELECT id FROM postacie WHERE nazwa = 'Mr. Hands'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Przechwycenie zrzutu zaopatrzenia'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Przechwycenie zrzutu zaopatrzenia'), (SELECT id FROM postacie WHERE nazwa = 'Mr. Hands'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Wtyczka w szeregach Barghest'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Wtyczka w szeregach Barghest'), (SELECT id FROM postacie WHERE nazwa = 'Alex'), 'wsparcie'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Wtyczka w szeregach Barghest'), (SELECT id FROM postacie WHERE nazwa = 'Kurt Hansen'), 'przeciwnik'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Ucieczka z bunkra w Dogtown'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ucieczka z bunkra w Dogtown'), (SELECT id FROM postacie WHERE nazwa = 'Songbird (So Mi)'), 'kontakt'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ucieczka z bunkra w Dogtown'), (SELECT id FROM postacie WHERE nazwa = 'Solomon Reed'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Złota ręka Mr. Handsa'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Złota ręka Mr. Handsa'), (SELECT id FROM postacie WHERE nazwa = 'Mr. Hands'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Wywiad w ruinach wieżowca'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Wywiad w ruinach wieżowca'), (SELECT id FROM postacie WHERE nazwa = 'Alex'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Cena wolności w strefie'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cena wolności w strefie'), (SELECT id FROM postacie WHERE nazwa = 'Rosalind Myers'), 'kontakt'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Cena wolności w strefie'), (SELECT id FROM postacie WHERE nazwa = 'Solomon Reed'), 'wsparcie'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Nocna zmiana w porcie lotniczym'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Nocna zmiana w porcie lotniczym'), (SELECT id FROM postacie WHERE nazwa = 'Mr. Hands'), 'zleceniodawca'),

    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatni rozkaz w Dogtown'), (SELECT id FROM postacie WHERE nazwa = 'V'), 'wykonawca'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatni rozkaz w Dogtown'), (SELECT id FROM postacie WHERE nazwa = 'Kurt Hansen'), 'cel'),
    ((SELECT id FROM kontrakty WHERE tytul = 'Ostatni rozkaz w Dogtown'), (SELECT id FROM postacie WHERE nazwa = 'Solomon Reed'), 'wsparcie');


    