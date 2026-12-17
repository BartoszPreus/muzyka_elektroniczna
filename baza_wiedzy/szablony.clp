(deftemplate polecony
   (slot krok (type INTEGER) (range 1 ?VARIABLE))
   (slot album (type SYMBOL))
   (slot powod (type SYMBOL)))

(deftemplate ocena
   (slot krok (type INTEGER) (range 0 ?VARIABLE))
   (slot reakcja (type SYMBOL)))

(deftemplate pytanie
   (slot krok (type INTEGER) (range 0 ?VARIABLE))
   (slot temat (type SYMBOL))
   (slot rodzaj (type SYMBOL)
         (allowed-symbols wybor-startu ocena-albumu))
   (multislot opcje (type SYMBOL)))

(deftemplate propozycja
   (slot krok (type INTEGER) (range 1 ?VARIABLE))
   (slot reakcja (type SYMBOL)))

(deftemplate koniec-sciezki
   (slot krok (type INTEGER) (range 1 ?VARIABLE)))

(deftemplate wniosek
   (slot krok (type INTEGER))
   (slot album (type SYMBOL)))
