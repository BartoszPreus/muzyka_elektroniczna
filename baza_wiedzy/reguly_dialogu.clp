(defrule pytaj-o-gust-muzyczny
   (logical (not (ocena (krok 0))))
   =>
   (assert (pytanie (krok 0) (temat gust-muzyczny) (rodzaj wybor-startu)
                    (opcje lubie-rock lubie-rap zaczynam-od-discovery))))

(defrule pytaj-o-radiohead-ok-computer
   (logical (polecony (krok ?k) (album radiohead-ok-computer))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat radiohead-ok-computer) (rodzaj ocena-albumu)
                    (opcje to-wciaz-zwykly-rock
                           to-jest-to))))

(defrule pytaj-o-radiohead-kid-a
   (logical (polecony (krok ?k) (album radiohead-kid-a))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat radiohead-kid-a) (rodzaj ocena-albumu)
                    (opcje nawet-to-za-duzo-elektroniki
                           wiecej-bitow-i-piskow
                           jeszcze-nie-bez-gitar
                           wiecej-elektroniki-z-wokalem
                           to-jest-to))))

(defrule pytaj-o-godspeed-lift-your-skinny-fists
   (logical (polecony (krok ?k) (album godspeed-lift-your-skinny-fists))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat godspeed-lift-your-skinny-fists) (rodzaj ocena-albumu)
                    (opcje elektronika-z-narastaniem
                           duzo-bardziej-minimalistycznie
                           postrockowa-struktura-i-rozmach
                           to-jest-to))))

(defrule pytaj-o-the-knife-silent-shout
   (logical (polecony (krok ?k) (album the-knife-silent-shout))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat the-knife-silent-shout) (rodzaj ocena-albumu)
                    (opcje za-dziwne
                           bez-wokalu-i-bardziej-skupione
                           to-jest-to))))

(defrule pytaj-o-darkside-psychic
   (logical (polecony (krok ?k) (album darkside-psychic))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat darkside-psychic) (rodzaj ocena-albumu)
                    (opcje gotow-porzucic-gitary
                           gotow-na-elektronike
                           dokad-dalej
                           to-jest-to))))

(defrule pytaj-o-nicolas-jaar
   (logical (polecony (krok ?k) (album nicolas-jaar))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat nicolas-jaar) (rodzaj ocena-albumu)
                    (opcje bardziej-skupione-na-wokalu
                           za-geste-i-za-melodyjne
                           to-jest-to))))

(defrule pytaj-o-villalobos-alcachofa
   (logical (polecony (krok ?k) (album villalobos-alcachofa))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat villalobos-alcachofa) (rodzaj koniec-sciezki)
                    (opcje to-jest-to))))

(defrule pytaj-o-bonobo-black-sands
   (logical (polecony (krok ?k) (album bonobo-black-sands))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat bonobo-black-sands) (rodzaj ocena-albumu)
                    (opcje bardziej-na-luzie
                           to-jest-to))))

(defrule pytaj-o-tycho-dive
   (logical (polecony (krok ?k) (album tycho-dive))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat tycho-dive) (rodzaj ocena-albumu)
                    (opcje jak-film-z-lat-80
                           to-jest-to))))

(defrule pytaj-o-boards-of-canada
   (logical (polecony (krok ?k) (album boards-of-canada))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat boards-of-canada) (rodzaj ocena-albumu)
                    (opcje bardziej-elektrycznie
                           to-jest-to))))

(defrule pytaj-o-aphex-twin-ambient-works
   (logical (polecony (krok ?k) (album aphex-twin-ambient-works))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat aphex-twin-ambient-works) (rodzaj ocena-albumu)
                    (opcje brzmi-staro-cos-nowszego
                           to-jest-to))))

(defrule pytaj-o-aphex-twin-drukqs
   (logical (polecony (krok ?k) (album aphex-twin-drukqs))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat aphex-twin-drukqs) (rodzaj ocena-albumu)
                    (opcje bez-perkusji
                           dodac-rowny-bit
                           jeszcze-dziksze-bity
                           to-jest-to))))

(defrule pytaj-o-autechre-amber
   (logical (polecony (krok ?k) (album autechre-amber))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat autechre-amber) (rodzaj ocena-albumu)
                    (opcje wiecej-takiej-elektroniki
                           to-jest-to))))

(defrule pytaj-o-fuck-buttons-tarot-sport
   (logical (polecony (krok ?k) (album fuck-buttons-tarot-sport))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat fuck-buttons-tarot-sport) (rodzaj ocena-albumu)
                    (opcje wiecej-ale-ciszej
                           to-jest-to))))

(defrule pytaj-o-neu
   (logical (polecony (krok ?k) (album neu))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat neu) (rodzaj ocena-albumu)
                    (opcje to-samo-ale-elektronicznie
                           wiecej-wplywow-elektroniki
                           to-jest-to))))

(defrule pytaj-o-kashiwa-daisuke
   (logical (polecony (krok ?k) (album kashiwa-daisuke))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat kashiwa-daisuke) (rodzaj ocena-albumu)
                    (opcje glitchowa-perkusja
                           bardziej-ambientowe-fragmenty
                           to-jest-to))))

(defrule pytaj-o-tangerine-dream-phaedra
   (logical (polecony (krok ?k) (album tangerine-dream-phaedra))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat tangerine-dream-phaedra) (rodzaj ocena-albumu)
                    (opcje krocej-i-beztrosko
                           wiecej-ambientu
                           to-jest-to))))

(defrule pytaj-o-klaus-schulze-timewind
   (logical (polecony (krok ?k) (album klaus-schulze-timewind))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat klaus-schulze-timewind) (rodzaj ocena-albumu)
                    (opcje wiecej-perkusji
                           dodac-rowny-bit
                           to-jest-to))))

(defrule pytaj-o-gottsching-e2-e4
   (logical (polecony (krok ?k) (album gottsching-e2-e4))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat gottsching-e2-e4) (rodzaj ocena-albumu)
                    (opcje juz-w-pelni-elektronicznie
                           to-jest-to))))

(defrule pytaj-o-mort-garson-plantasia
   (logical (polecony (krok ?k) (album mort-garson-plantasia))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat mort-garson-plantasia) (rodzaj koniec-sciezki)
                    (opcje to-jest-to))))

(defrule pytaj-o-global-communication
   (logical (polecony (krok ?k) (album global-communication))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat global-communication) (rodzaj ocena-albumu)
                    (opcje jeszcze-wiecej-ambientu
                           to-jest-to))))

(defrule pytaj-o-the-orb-ultraworld
   (logical (polecony (krok ?k) (album the-orb-ultraworld))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat the-orb-ultraworld) (rodzaj ocena-albumu)
                    (opcje troche-mniej-ambientu
                           to-jest-to))))

(defrule pytaj-o-machinedrum-rooms
   (logical (polecony (krok ?k) (album machinedrum-rooms))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat machinedrum-rooms) (rodzaj ocena-albumu)
                    (opcje perkusja-dziesiec-razy-mocniej
                           to-jest-to))))

(defrule pytaj-o-flying-lotus-cosmogramma
   (logical (polecony (krok ?k) (album flying-lotus-cosmogramma))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat flying-lotus-cosmogramma) (rodzaj ocena-albumu)
                    (opcje to-samo-ale-w-dzungli
                           to-jest-to))))

(defrule pytaj-o-kanye-west-808s
   (logical (polecony (krok ?k) (album kanye-west-808s))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat kanye-west-808s) (rodzaj ocena-albumu)
                    (opcje fajne-hiphopowe-bity
                           prawdziwy-rap
                           to-jest-to))))

(defrule pytaj-o-nujabes
   (logical (polecony (krok ?k) (album nujabes))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat nujabes) (rodzaj ocena-albumu)
                    (opcje bujne-organiczne-brzmienia
                           dziwniej-i-bardziej-koslawo
                           to-jest-to))))

(defrule pytaj-o-girl-talk
   (logical (polecony (krok ?k) (album girl-talk))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat girl-talk) (rodzaj ocena-albumu)
                    (opcje wiecej-samplowania
                           to-jest-to))))

(defrule pytaj-o-avalanches-since-i-left-you
   (logical (polecony (krok ?k) (album avalanches-since-i-left-you))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat avalanches-since-i-left-you) (rodzaj ocena-albumu)
                    (opcje sample-z-hiphopowym-klimatem
                           mroczniej-i-smutniej
                           to-jest-to))))

(defrule pytaj-o-dj-shadow-endtroducing
   (logical (polecony (krok ?k) (album dj-shadow-endtroducing))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat dj-shadow-endtroducing) (rodzaj ocena-albumu)
                    (opcje wiecej-instrumentalnych-bitow
                           to-jest-to))))

(defrule pytaj-o-burial-untrue
   (logical (polecony (krok ?k) (album burial-untrue))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat burial-untrue) (rodzaj ocena-albumu)
                    (opcje radosniej-i-lzej
                           bez-sampli-mroczny-klimat
                           to-jest-to))))

(defrule pytaj-o-tokimonsta-midnight-menu
   (logical (polecony (krok ?k) (album tokimonsta-midnight-menu))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat tokimonsta-midnight-menu) (rodzaj ocena-albumu)
                    (opcje jeszcze-dziwniej-i-bardziej-koslawo
                           te-bity-ale-mrocznie-i-operowo
                           te-bity-ale-bardziej-kosmicznie
                           gotow-na-klasyke
                           to-jest-to))))

(defrule pytaj-o-massive-attack-mezzanine
   (logical (polecony (krok ?k) (album massive-attack-mezzanine))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat massive-attack-mezzanine) (rodzaj ocena-albumu)
                    (opcje klimat-buriala-byl-lepszy
                           to-jest-to))))

(defrule pytaj-o-james-blake
   (logical (polecony (krok ?k) (album james-blake))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat james-blake) (rodzaj koniec-sciezki)
                    (opcje to-jest-to))))

(defrule pytaj-o-lone-galaxy-garden
   (logical (polecony (krok ?k) (album lone-galaxy-garden))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat lone-galaxy-garden) (rodzaj ocena-albumu)
                    (opcje las-deszczowy-ale-mniej-szalony
                           dziwne-wokale-i-perkusja
                           to-jest-to))))

(defrule pytaj-o-fsol-lifeforms
   (logical (polecony (krok ?k) (album fsol-lifeforms))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat fsol-lifeforms) (rodzaj ocena-albumu)
                    (opcje gotow-na-ambient
                           to-jest-to))))

(defrule pytaj-o-fsol-accelerator
   (logical (polecony (krok ?k) (album fsol-accelerator))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat fsol-accelerator) (rodzaj ocena-albumu)
                    (opcje wiecej
                           jak-pod-wplywem
                           szybka-mocna-perkusja
                           to-jest-to))))

(defrule pytaj-o-venetian-snares
   (logical (polecony (krok ?k) (album venetian-snares))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat venetian-snares) (rodzaj ocena-albumu)
                    (opcje spokojniejsza-perkusja
                           to-jest-to))))

(defrule pytaj-o-shpongle
   (logical (polecony (krok ?k) (album shpongle))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat shpongle) (rodzaj ocena-albumu)
                    (opcje szybka-mocna-perkusja
                           duza-kolekcja-do-tanca
                           to-jest-to))))

(defrule pytaj-o-goldie-timeless
   (logical (polecony (krok ?k) (album goldie-timeless))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat goldie-timeless) (rodzaj ocena-albumu)
                    (opcje mrozne-pustkowie
                           to-jest-to))))

(defrule pytaj-o-orbital-brown-album
   (logical (polecony (krok ?k) (album orbital-brown-album))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat orbital-brown-album) (rodzaj ocena-albumu)
                    (opcje podobal-sie-halcyon
                           nie-chce-przestac-tanczyc
                           mniej-melodii-bardziej-subtelnie
                           polaczyc-ambient-z-tanecznym
                           to-jest-to))))

(defrule pytaj-o-brian-eno-ambient-2
   (logical (polecony (krok ?k) (album brian-eno-ambient-2))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat brian-eno-ambient-2) (rodzaj ocena-albumu)
                    (opcje za-gesty-album
                           polaczyc-ambient-z-tanecznym
                           to-jest-to))))

(defrule pytaj-o-brian-eno-ambient-1
   (logical (polecony (krok ?k) (album brian-eno-ambient-1))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat brian-eno-ambient-1) (rodzaj koniec-sciezki)
                    (opcje to-jest-to))))

(defrule pytaj-o-jon-hopkins-immunity
   (logical (polecony (krok ?k) (album jon-hopkins-immunity))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat jon-hopkins-immunity) (rodzaj ocena-albumu)
                    (opcje pianino-bez-ciezkich-fragmentow
                           ciezsze-fragmenty
                           to-jest-to))))

(defrule pytaj-o-helios-eingya
   (logical (polecony (krok ?k) (album helios-eingya))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat helios-eingya) (rodzaj koniec-sciezki)
                    (opcje to-jest-to))))

(defrule pytaj-o-daft-punk-discovery
   (logical (polecony (krok ?k) (album daft-punk-discovery))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat daft-punk-discovery) (rodzaj ocena-albumu)
                    (opcje bardziej-plemiennie
                           brudniej
                           duza-kolekcja-do-tanca
                           klasyczna-taneczna-elektronika
                           to-jest-to))))

(defrule pytaj-o-justice-cross
   (logical (polecony (krok ?k) (album justice-cross))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat justice-cross) (rodzaj koniec-sciezki)
                    (opcje to-jest-to))))

(defrule pytaj-o-northern-exposure
   (logical (polecony (krok ?k) (album northern-exposure))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat northern-exposure) (rodzaj koniec-sciezki)
                    (opcje to-jest-to))))

(defrule wniosek-koncowy
   (logical (polecony (krok ?k) (album ?album))
            (ocena (krok ?k) (reakcja to-jest-to)))
   =>
   (assert (wniosek (krok ?k) (album ?album))))
