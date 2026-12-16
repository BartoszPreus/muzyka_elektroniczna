import json
import os
import sys

try:
    import clips
except ImportError:
    print("Brak biblioteki clipspy. Zainstaluj ja poleceniem: pip install -r requirements.txt")
    sys.exit(1)

from silnik import Silnik
from gui import Aplikacja

folder = os.path.dirname(os.path.abspath(__file__))

with open(os.path.join(folder, "zasoby", "teksty_pl.json"), encoding="utf-8") as plik:
    teksty = json.load(plik)

silnik = Silnik(os.path.join(folder, "baza_wiedzy"))
okno = Aplikacja(silnik, teksty)
okno.mainloop()
