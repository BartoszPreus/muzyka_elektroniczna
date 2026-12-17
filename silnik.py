import os
import clips


class Silnik:
    def __init__(self, folder_bazy):
        self.env = clips.Environment()
        self.env.load(os.path.join(folder_bazy, "szablony.clp"))
        self.env.load(os.path.join(folder_bazy, "reguly_dialogu.clp"))
        self.env.load(os.path.join(folder_bazy, "reguly_polecania.clp"))
        self.env.eval("(watch facts)")
        self.env.eval("(watch rules)")
        self.od_nowa()

    def fakty(self, nazwa):
        return [f for f in self.env.facts() if f.template.name == nazwa]

    def od_nowa(self):
        self.env.reset()
        self.env.run()

    def pytanie(self):
        pytania = self.fakty("pytanie")
        if len(pytania) == 0:
            return None
        p = max(pytania, key=lambda f: f["krok"])
        krok = p["krok"]
        propozycje = [str(f["reakcja"]) for f in self.fakty("propozycja") if f["krok"] == krok]
        rodzaj = str(p["rodzaj"])
        for f in self.fakty("koniec-sciezki"):
            if f["krok"] == krok:
                rodzaj = "koniec-sciezki"
        return {
            "krok": krok,
            "temat": str(p["temat"]),
            "rodzaj": rodzaj,
            "opcje": propozycje + [str(o) for o in p["opcje"]],
        }

    def odpowiedz(self, krok, reakcja):
        self.env.assert_string(f"(ocena (krok {krok}) (reakcja {reakcja}))")
        self.env.run()

    def cofnij(self):
        oceny = self.fakty("ocena")
        if len(oceny) == 0:
            return None
        ostatnia = max(oceny, key=lambda f: f["krok"])
        reakcja = str(ostatnia["reakcja"])
        ostatnia.retract()
        self.env.run()
        return reakcja

    def sciezka(self):
        polecone = sorted(self.fakty("polecony"), key=lambda f: f["krok"])
        return [(f["krok"], str(f["album"]), str(f["powod"])) for f in polecone]

    def wniosek(self):
        wnioski = self.fakty("wniosek")
        if len(wnioski) == 0:
            return None
        return str(wnioski[0]["album"])
