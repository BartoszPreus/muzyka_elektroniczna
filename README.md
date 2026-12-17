# Muzyka elektroniczna dla ludzi, którzy nie lubią muzyki elektronicznej

**Autorzy:** 
- Oliwier Gołembiewski 164170
- Bartosz Preus 164056

## Opis działania
Regułowy system ekspercki w CLIPS z interfejsem graficznym w Pythonie (tkinter). Wiedza pochodzi
z wykresu „Electronic Music for People Who Don't Like Electronic Music v1.0”.

Użytkownik wybiera punkt startowy (rock, rap albo „Discovery” Daft Punk), a system poleca mu album.
Po każdym albumie użytkownik wybiera swoją reakcję (np. „Nawet tu jest dla mnie za dużo elektroniki”),
a reguły bazy wiedzy wnioskują, jaki album polecić dalej. Kończy się to, gdy użytkownik wybierze
„To jest to!”. W dowolnym momencie można się cofnąć i spróbować innej ścieżki.

- `baza_wiedzy/*.clp`: szablony faktów i 201 reguł (reguły polecania odpowiadają strzałkom
  wykresu, reguły dialogu zadają pytania o polecony album i proponują tylko te reakcje,
  które prowadzą do albumów jeszcze nieobecnych na ścieżce),
- `zasoby/teksty_pl.json`: teksty wyświetlane użytkownikowi (nazwy albumów, treść reakcji, napisy
  interfejsu); klucze w tym pliku to te same symbole, których używa baza wiedzy,
- `silnik.py`: komunikacja z CLIPS przez clipspy, `gui.py`: interfejs, `main.py`: start programu.

Okno konsoli pokazuje przebieg wnioskowania (dodawane/usuwane fakty i odpalane reguły).

## Wymagania
- Python 3.9 lub nowszy (testowano na 3.12 i 3.14.5)
- clipspy 1.0.6 (zawiera CLIPS 6.42, osobna instalacja CLIPS nie jest potrzebna)
- PyInstaller 6.22.3 (tylko do kompilacji)

Wszystkie biblioteki są w `requirements.txt`.

## Uruchomienie
W katalogu projektu:
```
pip install -r requirements.txt
python main.py
```
Kompilacja do pliku wykonywalnego. PyInstaller pakuje Pythona, clipspy, bazę wiedzy i pliki
zasobów w jeden plik `dist\MuzykaElektroniczna.exe`, który działa bez instalowania czegokolwiek:
```
python -m PyInstaller --onefile --name MuzykaElektroniczna --add-data "baza_wiedzy;baza_wiedzy" --add-data "zasoby;zasoby" --collect-all clips main.py
```
