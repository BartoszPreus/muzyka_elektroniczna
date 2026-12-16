import tkinter as tk
from tkinter import messagebox
import urllib.parse
import webbrowser

TLO_OKNA = "#111418"
TLO = "#1c2128"
TEKST = "white"
SZARY = "#8b949e"
POMARANCZOWY = "#ff8a3d"


class Aplikacja(tk.Tk):
    def __init__(self, silnik, teksty):
        super().__init__()
        self.silnik = silnik
        self.teksty = teksty
        self.napisy = teksty["interfejs"]
        self.wybor = tk.StringVar()
        self.biezace_pytanie = None
        self.biezacy_album = None

        self.title(self.napisy["tytul"])
        self.geometry("1060x640")
        self.configure(bg=TLO_OKNA, padx=20, pady=15)

        tk.Label(self, text=self.napisy["tytul"], bg=TLO_OKNA, fg=TEKST,
                 font=("Segoe UI", 16, "bold")).pack(anchor="w")
        tk.Label(self, text=self.napisy["podtytul"], bg=TLO_OKNA, fg=SZARY).pack(anchor="w", pady=(0, 15))

        lewa = tk.Frame(self, bg=TLO, padx=20, pady=20)
        lewa.pack(side="left", fill="both", expand=True)
        prawa = tk.Frame(self, bg=TLO, padx=15, pady=15)
        prawa.pack(side="right", fill="y", padx=(15, 0))

        self.lbl_krok = tk.Label(lewa, bg=TLO, fg=POMARANCZOWY, font=("Segoe UI", 10, "bold"))
        self.lbl_krok.pack(anchor="w")
        self.lbl_wykonawca = tk.Label(lewa, bg=TLO, fg=TEKST, font=("Segoe UI", 22, "bold"))
        self.lbl_wykonawca.pack(anchor="w")
        self.lbl_album = tk.Label(lewa, bg=TLO, fg=SZARY, font=("Segoe UI", 15), wraplength=560, justify="left")
        self.lbl_album.pack(anchor="w")
        self.btn_posluchaj = tk.Button(lewa, text=self.napisy["posluchaj"], command=self.posluchaj)
        self.btn_posluchaj.pack(anchor="w", pady=10)
        self.lbl_pytanie = tk.Label(lewa, bg=TLO, fg=TEKST, font=("Segoe UI", 12, "bold"),
                                    wraplength=560, justify="left")
        self.lbl_pytanie.pack(anchor="w", pady=(10, 5))
        self.ramka_opcji = tk.Frame(lewa, bg=TLO)
        self.ramka_opcji.pack(fill="x")

        przyciski = tk.Frame(lewa, bg=TLO)
        przyciski.pack(side="bottom", fill="x")
        tk.Button(przyciski, text=self.napisy["od_nowa"], width=10, command=self.od_nowa).pack(side="left")
        self.btn_dalej = tk.Button(przyciski, text=self.napisy["dalej"], width=10, bg=POMARANCZOWY,
                                   command=self.dalej)
        self.btn_dalej.pack(side="right")
        self.btn_cofnij = tk.Button(przyciski, text=self.napisy["cofnij"], width=10, command=self.cofnij)
        self.btn_cofnij.pack(side="right", padx=10)

        tk.Label(prawa, text=self.napisy["sciezka"], bg=TLO, fg=TEKST,
                 font=("Segoe UI", 12, "bold")).pack(anchor="w")
        self.lista_sciezki = tk.Text(prawa, width=45, bg=TLO, fg=TEKST, relief="flat",
                                     highlightthickness=0, wrap="word", font=("Segoe UI", 10))
        self.lista_sciezki.tag_configure("powod", foreground=SZARY)
        self.lista_sciezki.tag_configure("wniosek", foreground=POMARANCZOWY)
        self.lista_sciezki.pack(fill="y", expand=True, pady=5)

        self.odswiez()

    def album(self, temat):
        if temat in self.teksty["albumy"]:
            return self.teksty["albumy"][temat]
        return self.teksty["tematy"][temat]

    def reakcja(self, temat, symbol):
        reakcje = self.album(temat)["reakcje"]
        if symbol in reakcje:
            return reakcje[symbol]
        return self.teksty["reakcje_wspolne"][symbol]

    def powod(self, poprzedni, symbol):
        if poprzedni is not None:
            return self.reakcja(poprzedni, symbol)
        for opis in self.teksty["tematy"].values():
            if symbol in opis["reakcje"]:
                return opis["reakcje"][symbol]
        return symbol

    def odswiez(self, zaznaczona=None):
        if zaznaczona is None:
            zaznaczona = ""
        self.wybor.set(zaznaczona)
        for widget in self.ramka_opcji.winfo_children():
            widget.destroy()

        wniosek = self.silnik.wniosek()
        if wniosek is not None:
            self.pokaz_wniosek(wniosek)
        else:
            self.pokaz_pytanie(self.silnik.pytanie())
        self.pokaz_sciezke(wniosek)

    def pokaz_pytanie(self, pytanie):
        self.biezace_pytanie = pytanie
        if pytanie["temat"] in self.teksty["albumy"]:
            self.biezacy_album = pytanie["temat"]
            self.lbl_krok.config(text=self.napisy["krok"].format(krok=pytanie["krok"]))
            self.btn_posluchaj.config(state="normal")
        else:
            self.biezacy_album = None
            self.lbl_krok.config(text="")
            self.btn_posluchaj.config(state="disabled")

        opis = self.album(pytanie["temat"])
        self.lbl_wykonawca.config(text=opis["wykonawca"])
        self.lbl_album.config(text=opis["tytul"])
        self.lbl_pytanie.config(text=self.teksty["pytania"][pytanie["rodzaj"]])

        for opcja in pytanie["opcje"]:
            tk.Radiobutton(self.ramka_opcji, text=self.reakcja(pytanie["temat"], opcja), value=opcja,
                           variable=self.wybor, tristatevalue="brak", bg=TLO, fg=TEKST,
                           selectcolor=TLO, activebackground=TLO, activeforeground=TEKST,
                           highlightthickness=0, font=("Segoe UI", 11), wraplength=520,
                           justify="left").pack(anchor="w", pady=2)

        self.btn_dalej.config(state="normal")
        if pytanie["krok"] == 0:
            self.btn_cofnij.config(state="disabled")
        else:
            self.btn_cofnij.config(state="normal")

    def pokaz_wniosek(self, album):
        self.biezace_pytanie = None
        self.biezacy_album = album
        opis = self.album(album)
        self.lbl_krok.config(text=self.napisy["wniosek_naglowek"])
        self.lbl_wykonawca.config(text=opis["wykonawca"])
        self.lbl_album.config(text=opis["tytul"])
        dlugosc = len(self.silnik.sciezka())
        self.lbl_pytanie.config(text=self.napisy["wniosek_opis"].format(liczba=dlugosc))
        self.btn_posluchaj.config(state="normal")
        self.btn_dalej.config(state="disabled")
        self.btn_cofnij.config(state="normal")

    def pokaz_sciezke(self, wniosek):
        self.lista_sciezki.config(state="normal")
        self.lista_sciezki.delete("1.0", "end")
        sciezka = self.silnik.sciezka()
        poprzedni = None
        for krok, album, powod in sciezka:
            opis = self.album(album)
            powod_tekst = self.napisy["powod"].format(powod=self.powod(poprzedni, powod))
            poprzedni = album
            self.lista_sciezki.insert("end", powod_tekst + "\n", "powod")
            linia = f"{krok}. {opis['wykonawca']} - {opis['tytul']}\n\n"
            if wniosek is not None and krok == len(sciezka):
                self.lista_sciezki.insert("end", linia, "wniosek")
            else:
                self.lista_sciezki.insert("end", linia)
        self.lista_sciezki.config(state="disabled")

    def dalej(self):
        if self.biezace_pytanie is None:
            return
        if self.wybor.get() == "":
            messagebox.showinfo(self.napisy["tytul"], self.napisy["brak_wyboru"])
            return
        self.silnik.odpowiedz(self.biezace_pytanie["krok"], self.wybor.get())
        self.odswiez()

    def cofnij(self):
        poprzednia = self.silnik.cofnij()
        self.odswiez(poprzednia)

    def od_nowa(self):
        self.silnik.od_nowa()
        self.odswiez()

    def posluchaj(self):
        if self.biezacy_album is None:
            return
        opis = self.album(self.biezacy_album)
        zapytanie = urllib.parse.quote_plus(self.napisy["zapytanie"].format(wykonawca=opis["wykonawca"],
                                                                          tytul=opis["tytul"]))
        webbrowser.open(self.napisy["wyszukiwanie"].format(zapytanie=zapytanie))
