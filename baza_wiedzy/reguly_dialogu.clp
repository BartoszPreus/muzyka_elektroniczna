(defrule pytaj-o-gust-muzyczny
   (logical (not (ocena (krok 0))))
   =>
   (assert (pytanie (krok 0) (temat gust-muzyczny) (rodzaj wybor-startu)
                    (opcje lubie-rock lubie-rap zaczynam-od-discovery))))

(defrule pytaj-o-radiohead-ok-computer
   (logical (polecony (krok ?k) (album radiohead-ok-computer))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat radiohead-ok-computer) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--radiohead-ok-computer--to-wciaz-zwykly-rock
   (logical (pytanie (krok ?k) (temat radiohead-ok-computer))
            (not (polecony (album radiohead-kid-a))))
   =>
   (assert (propozycja (krok ?k) (reakcja to-wciaz-zwykly-rock))))

(defrule pytaj-o-radiohead-kid-a
   (logical (polecony (krok ?k) (album radiohead-kid-a))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat radiohead-kid-a) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--radiohead-kid-a--nawet-to-za-duzo-elektroniki
   (logical (pytanie (krok ?k) (temat radiohead-kid-a))
            (not (polecony (album godspeed-lift-your-skinny-fists))))
   =>
   (assert (propozycja (krok ?k) (reakcja nawet-to-za-duzo-elektroniki))))

(defrule zaproponuj--radiohead-kid-a--wiecej-bitow-i-piskow
   (logical (pytanie (krok ?k) (temat radiohead-kid-a))
            (not (polecony (album autechre-amber))))
   =>
   (assert (propozycja (krok ?k) (reakcja wiecej-bitow-i-piskow))))

(defrule zaproponuj--radiohead-kid-a--jeszcze-nie-bez-gitar
   (logical (pytanie (krok ?k) (temat radiohead-kid-a))
            (not (polecony (album darkside-psychic))))
   =>
   (assert (propozycja (krok ?k) (reakcja jeszcze-nie-bez-gitar))))

(defrule zaproponuj--radiohead-kid-a--wiecej-elektroniki-z-wokalem
   (logical (pytanie (krok ?k) (temat radiohead-kid-a))
            (not (polecony (album the-knife-silent-shout))))
   =>
   (assert (propozycja (krok ?k) (reakcja wiecej-elektroniki-z-wokalem))))

(defrule pytaj-o-godspeed-lift-your-skinny-fists
   (logical (polecony (krok ?k) (album godspeed-lift-your-skinny-fists))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat godspeed-lift-your-skinny-fists) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--godspeed-lift-your-skinny-fists--elektronika-z-narastaniem
   (logical (pytanie (krok ?k) (temat godspeed-lift-your-skinny-fists))
            (not (polecony (album fuck-buttons-tarot-sport))))
   =>
   (assert (propozycja (krok ?k) (reakcja elektronika-z-narastaniem))))

(defrule zaproponuj--godspeed-lift-your-skinny-fists--duzo-bardziej-minimalistycznie
   (logical (pytanie (krok ?k) (temat godspeed-lift-your-skinny-fists))
            (not (polecony (album neu))))
   =>
   (assert (propozycja (krok ?k) (reakcja duzo-bardziej-minimalistycznie))))

(defrule zaproponuj--godspeed-lift-your-skinny-fists--postrockowa-struktura-i-rozmach
   (logical (pytanie (krok ?k) (temat godspeed-lift-your-skinny-fists))
            (not (polecony (album kashiwa-daisuke))))
   =>
   (assert (propozycja (krok ?k) (reakcja postrockowa-struktura-i-rozmach))))

(defrule pytaj-o-the-knife-silent-shout
   (logical (polecony (krok ?k) (album the-knife-silent-shout))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat the-knife-silent-shout) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--the-knife-silent-shout--za-dziwne
   (logical (pytanie (krok ?k) (temat the-knife-silent-shout))
            (not (polecony (album darkside-psychic))))
   =>
   (assert (propozycja (krok ?k) (reakcja za-dziwne))))

(defrule zaproponuj--the-knife-silent-shout--bez-wokalu-i-bardziej-skupione
   (logical (pytanie (krok ?k) (temat the-knife-silent-shout))
            (not (polecony (album tokimonsta-midnight-menu))))
   =>
   (assert (propozycja (krok ?k) (reakcja bez-wokalu-i-bardziej-skupione))))

(defrule pytaj-o-darkside-psychic
   (logical (polecony (krok ?k) (album darkside-psychic))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat darkside-psychic) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--darkside-psychic--gotow-porzucic-gitary
   (logical (pytanie (krok ?k) (temat darkside-psychic))
            (not (polecony (album james-blake))))
   =>
   (assert (propozycja (krok ?k) (reakcja gotow-porzucic-gitary))))

(defrule zaproponuj--darkside-psychic--gotow-na-elektronike
   (logical (pytanie (krok ?k) (temat darkside-psychic))
            (not (polecony (album nicolas-jaar))))
   =>
   (assert (propozycja (krok ?k) (reakcja gotow-na-elektronike))))

(defrule zaproponuj--darkside-psychic--dokad-dalej
   (logical (pytanie (krok ?k) (temat darkside-psychic))
            (not (polecony (album bonobo-black-sands))))
   =>
   (assert (propozycja (krok ?k) (reakcja dokad-dalej))))

(defrule pytaj-o-nicolas-jaar
   (logical (polecony (krok ?k) (album nicolas-jaar))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat nicolas-jaar) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--nicolas-jaar--bardziej-skupione-na-wokalu
   (logical (pytanie (krok ?k) (temat nicolas-jaar))
            (not (polecony (album james-blake))))
   =>
   (assert (propozycja (krok ?k) (reakcja bardziej-skupione-na-wokalu))))

(defrule zaproponuj--nicolas-jaar--za-geste-i-za-melodyjne
   (logical (pytanie (krok ?k) (temat nicolas-jaar))
            (not (polecony (album villalobos-alcachofa))))
   =>
   (assert (propozycja (krok ?k) (reakcja za-geste-i-za-melodyjne))))

(defrule pytaj-o-villalobos-alcachofa
   (logical (polecony (krok ?k) (album villalobos-alcachofa))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat villalobos-alcachofa) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule pytaj-o-bonobo-black-sands
   (logical (polecony (krok ?k) (album bonobo-black-sands))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat bonobo-black-sands) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--bonobo-black-sands--bardziej-na-luzie
   (logical (pytanie (krok ?k) (temat bonobo-black-sands))
            (not (polecony (album tycho-dive))))
   =>
   (assert (propozycja (krok ?k) (reakcja bardziej-na-luzie))))

(defrule pytaj-o-tycho-dive
   (logical (polecony (krok ?k) (album tycho-dive))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat tycho-dive) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--tycho-dive--jak-film-z-lat-80
   (logical (pytanie (krok ?k) (temat tycho-dive))
            (not (polecony (album boards-of-canada))))
   =>
   (assert (propozycja (krok ?k) (reakcja jak-film-z-lat-80))))

(defrule pytaj-o-boards-of-canada
   (logical (polecony (krok ?k) (album boards-of-canada))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat boards-of-canada) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--boards-of-canada--bardziej-elektrycznie
   (logical (pytanie (krok ?k) (temat boards-of-canada))
            (not (polecony (album aphex-twin-ambient-works))))
   =>
   (assert (propozycja (krok ?k) (reakcja bardziej-elektrycznie))))

(defrule pytaj-o-aphex-twin-ambient-works
   (logical (polecony (krok ?k) (album aphex-twin-ambient-works))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat aphex-twin-ambient-works) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--aphex-twin-ambient-works--brzmi-staro-cos-nowszego
   (logical (pytanie (krok ?k) (temat aphex-twin-ambient-works))
            (not (polecony (album flying-lotus-cosmogramma))))
   =>
   (assert (propozycja (krok ?k) (reakcja brzmi-staro-cos-nowszego))))

(defrule pytaj-o-aphex-twin-drukqs
   (logical (polecony (krok ?k) (album aphex-twin-drukqs))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat aphex-twin-drukqs) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--aphex-twin-drukqs--bez-perkusji
   (logical (pytanie (krok ?k) (temat aphex-twin-drukqs))
            (not (polecony (album klaus-schulze-timewind))))
   =>
   (assert (propozycja (krok ?k) (reakcja bez-perkusji))))

(defrule zaproponuj--aphex-twin-drukqs--dodac-rowny-bit
   (logical (pytanie (krok ?k) (temat aphex-twin-drukqs))
            (not (polecony (album the-orb-ultraworld))))
   =>
   (assert (propozycja (krok ?k) (reakcja dodac-rowny-bit))))

(defrule zaproponuj--aphex-twin-drukqs--jeszcze-dziksze-bity
   (logical (pytanie (krok ?k) (temat aphex-twin-drukqs))
            (not (polecony (album machinedrum-rooms))))
   =>
   (assert (propozycja (krok ?k) (reakcja jeszcze-dziksze-bity))))

(defrule pytaj-o-autechre-amber
   (logical (polecony (krok ?k) (album autechre-amber))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat autechre-amber) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--autechre-amber--wiecej-takiej-elektroniki
   (logical (pytanie (krok ?k) (temat autechre-amber))
            (not (polecony (album aphex-twin-drukqs))))
   =>
   (assert (propozycja (krok ?k) (reakcja wiecej-takiej-elektroniki))))

(defrule pytaj-o-fuck-buttons-tarot-sport
   (logical (polecony (krok ?k) (album fuck-buttons-tarot-sport))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat fuck-buttons-tarot-sport) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--fuck-buttons-tarot-sport--wiecej-ale-ciszej
   (logical (pytanie (krok ?k) (temat fuck-buttons-tarot-sport))
            (not (polecony (album tangerine-dream-phaedra))))
   =>
   (assert (propozycja (krok ?k) (reakcja wiecej-ale-ciszej))))

(defrule pytaj-o-neu
   (logical (polecony (krok ?k) (album neu))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat neu) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--neu--to-samo-ale-elektronicznie
   (logical (pytanie (krok ?k) (temat neu))
            (not (polecony (album klaus-schulze-timewind))))
   =>
   (assert (propozycja (krok ?k) (reakcja to-samo-ale-elektronicznie))))

(defrule zaproponuj--neu--wiecej-wplywow-elektroniki
   (logical (pytanie (krok ?k) (temat neu))
            (not (polecony (album gottsching-e2-e4))))
   =>
   (assert (propozycja (krok ?k) (reakcja wiecej-wplywow-elektroniki))))

(defrule pytaj-o-kashiwa-daisuke
   (logical (polecony (krok ?k) (album kashiwa-daisuke))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat kashiwa-daisuke) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--kashiwa-daisuke--glitchowa-perkusja
   (logical (pytanie (krok ?k) (temat kashiwa-daisuke))
            (not (polecony (album autechre-amber))))
   =>
   (assert (propozycja (krok ?k) (reakcja glitchowa-perkusja))))

(defrule zaproponuj--kashiwa-daisuke--bardziej-ambientowe-fragmenty
   (logical (pytanie (krok ?k) (temat kashiwa-daisuke))
            (not (polecony (album tangerine-dream-phaedra))))
   =>
   (assert (propozycja (krok ?k) (reakcja bardziej-ambientowe-fragmenty))))

(defrule pytaj-o-tangerine-dream-phaedra
   (logical (polecony (krok ?k) (album tangerine-dream-phaedra))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat tangerine-dream-phaedra) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--tangerine-dream-phaedra--krocej-i-beztrosko
   (logical (pytanie (krok ?k) (temat tangerine-dream-phaedra))
            (not (polecony (album mort-garson-plantasia))))
   =>
   (assert (propozycja (krok ?k) (reakcja krocej-i-beztrosko))))

(defrule zaproponuj--tangerine-dream-phaedra--wiecej-ambientu
   (logical (pytanie (krok ?k) (temat tangerine-dream-phaedra))
            (not (polecony (album global-communication))))
   =>
   (assert (propozycja (krok ?k) (reakcja wiecej-ambientu))))

(defrule pytaj-o-klaus-schulze-timewind
   (logical (polecony (krok ?k) (album klaus-schulze-timewind))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat klaus-schulze-timewind) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--klaus-schulze-timewind--wiecej-perkusji
   (logical (pytanie (krok ?k) (temat klaus-schulze-timewind))
            (not (polecony (album autechre-amber))))
   =>
   (assert (propozycja (krok ?k) (reakcja wiecej-perkusji))))

(defrule zaproponuj--klaus-schulze-timewind--dodac-rowny-bit
   (logical (pytanie (krok ?k) (temat klaus-schulze-timewind))
            (not (polecony (album the-orb-ultraworld))))
   =>
   (assert (propozycja (krok ?k) (reakcja dodac-rowny-bit))))

(defrule pytaj-o-gottsching-e2-e4
   (logical (polecony (krok ?k) (album gottsching-e2-e4))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat gottsching-e2-e4) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--gottsching-e2-e4--juz-w-pelni-elektronicznie
   (logical (pytanie (krok ?k) (temat gottsching-e2-e4))
            (not (polecony (album tangerine-dream-phaedra))))
   =>
   (assert (propozycja (krok ?k) (reakcja juz-w-pelni-elektronicznie))))

(defrule pytaj-o-mort-garson-plantasia
   (logical (polecony (krok ?k) (album mort-garson-plantasia))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat mort-garson-plantasia) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule pytaj-o-global-communication
   (logical (polecony (krok ?k) (album global-communication))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat global-communication) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--global-communication--jeszcze-wiecej-ambientu
   (logical (pytanie (krok ?k) (temat global-communication))
            (not (polecony (album brian-eno-ambient-2))))
   =>
   (assert (propozycja (krok ?k) (reakcja jeszcze-wiecej-ambientu))))

(defrule pytaj-o-the-orb-ultraworld
   (logical (polecony (krok ?k) (album the-orb-ultraworld))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat the-orb-ultraworld) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--the-orb-ultraworld--troche-mniej-ambientu
   (logical (pytanie (krok ?k) (temat the-orb-ultraworld))
            (not (polecony (album fsol-accelerator))))
   =>
   (assert (propozycja (krok ?k) (reakcja troche-mniej-ambientu))))

(defrule pytaj-o-machinedrum-rooms
   (logical (polecony (krok ?k) (album machinedrum-rooms))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat machinedrum-rooms) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--machinedrum-rooms--perkusja-dziesiec-razy-mocniej
   (logical (pytanie (krok ?k) (temat machinedrum-rooms))
            (not (polecony (album venetian-snares))))
   =>
   (assert (propozycja (krok ?k) (reakcja perkusja-dziesiec-razy-mocniej))))

(defrule pytaj-o-flying-lotus-cosmogramma
   (logical (polecony (krok ?k) (album flying-lotus-cosmogramma))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat flying-lotus-cosmogramma) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--flying-lotus-cosmogramma--to-samo-ale-w-dzungli
   (logical (pytanie (krok ?k) (temat flying-lotus-cosmogramma))
            (not (polecony (album lone-galaxy-garden))))
   =>
   (assert (propozycja (krok ?k) (reakcja to-samo-ale-w-dzungli))))

(defrule pytaj-o-kanye-west-808s
   (logical (polecony (krok ?k) (album kanye-west-808s))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat kanye-west-808s) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--kanye-west-808s--fajne-hiphopowe-bity
   (logical (pytanie (krok ?k) (temat kanye-west-808s))
            (not (polecony (album nujabes))))
   =>
   (assert (propozycja (krok ?k) (reakcja fajne-hiphopowe-bity))))

(defrule zaproponuj--kanye-west-808s--prawdziwy-rap
   (logical (pytanie (krok ?k) (temat kanye-west-808s))
            (not (polecony (album girl-talk))))
   =>
   (assert (propozycja (krok ?k) (reakcja prawdziwy-rap))))

(defrule pytaj-o-nujabes
   (logical (polecony (krok ?k) (album nujabes))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat nujabes) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--nujabes--bujne-organiczne-brzmienia
   (logical (pytanie (krok ?k) (temat nujabes))
            (not (polecony (album bonobo-black-sands))))
   =>
   (assert (propozycja (krok ?k) (reakcja bujne-organiczne-brzmienia))))

(defrule zaproponuj--nujabes--dziwniej-i-bardziej-koslawo
   (logical (pytanie (krok ?k) (temat nujabes))
            (not (polecony (album tokimonsta-midnight-menu))))
   =>
   (assert (propozycja (krok ?k) (reakcja dziwniej-i-bardziej-koslawo))))

(defrule pytaj-o-girl-talk
   (logical (polecony (krok ?k) (album girl-talk))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat girl-talk) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--girl-talk--wiecej-samplowania
   (logical (pytanie (krok ?k) (temat girl-talk))
            (not (polecony (album avalanches-since-i-left-you))))
   =>
   (assert (propozycja (krok ?k) (reakcja wiecej-samplowania))))

(defrule pytaj-o-avalanches-since-i-left-you
   (logical (polecony (krok ?k) (album avalanches-since-i-left-you))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat avalanches-since-i-left-you) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--avalanches-since-i-left-you--sample-z-hiphopowym-klimatem
   (logical (pytanie (krok ?k) (temat avalanches-since-i-left-you))
            (not (polecony (album dj-shadow-endtroducing))))
   =>
   (assert (propozycja (krok ?k) (reakcja sample-z-hiphopowym-klimatem))))

(defrule zaproponuj--avalanches-since-i-left-you--mroczniej-i-smutniej
   (logical (pytanie (krok ?k) (temat avalanches-since-i-left-you))
            (not (polecony (album burial-untrue))))
   =>
   (assert (propozycja (krok ?k) (reakcja mroczniej-i-smutniej))))

(defrule pytaj-o-dj-shadow-endtroducing
   (logical (polecony (krok ?k) (album dj-shadow-endtroducing))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat dj-shadow-endtroducing) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--dj-shadow-endtroducing--wiecej-instrumentalnych-bitow
   (logical (pytanie (krok ?k) (temat dj-shadow-endtroducing))
            (not (polecony (album nujabes))))
   =>
   (assert (propozycja (krok ?k) (reakcja wiecej-instrumentalnych-bitow))))

(defrule pytaj-o-burial-untrue
   (logical (polecony (krok ?k) (album burial-untrue))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat burial-untrue) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--burial-untrue--radosniej-i-lzej
   (logical (pytanie (krok ?k) (temat burial-untrue))
            (not (polecony (album tokimonsta-midnight-menu))))
   =>
   (assert (propozycja (krok ?k) (reakcja radosniej-i-lzej))))

(defrule zaproponuj--burial-untrue--bez-sampli-mroczny-klimat
   (logical (pytanie (krok ?k) (temat burial-untrue))
            (not (polecony (album massive-attack-mezzanine))))
   =>
   (assert (propozycja (krok ?k) (reakcja bez-sampli-mroczny-klimat))))

(defrule pytaj-o-tokimonsta-midnight-menu
   (logical (polecony (krok ?k) (album tokimonsta-midnight-menu))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat tokimonsta-midnight-menu) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--tokimonsta-midnight-menu--jeszcze-dziwniej-i-bardziej-koslawo
   (logical (pytanie (krok ?k) (temat tokimonsta-midnight-menu))
            (not (polecony (album flying-lotus-cosmogramma))))
   =>
   (assert (propozycja (krok ?k) (reakcja jeszcze-dziwniej-i-bardziej-koslawo))))

(defrule zaproponuj--tokimonsta-midnight-menu--te-bity-ale-mrocznie-i-operowo
   (logical (pytanie (krok ?k) (temat tokimonsta-midnight-menu))
            (not (polecony (album burial-untrue))))
   =>
   (assert (propozycja (krok ?k) (reakcja te-bity-ale-mrocznie-i-operowo))))

(defrule zaproponuj--tokimonsta-midnight-menu--te-bity-ale-bardziej-kosmicznie
   (logical (pytanie (krok ?k) (temat tokimonsta-midnight-menu))
            (not (polecony (album boards-of-canada))))
   =>
   (assert (propozycja (krok ?k) (reakcja te-bity-ale-bardziej-kosmicznie))))

(defrule zaproponuj--tokimonsta-midnight-menu--gotow-na-klasyke
   (logical (pytanie (krok ?k) (temat tokimonsta-midnight-menu))
            (not (polecony (album aphex-twin-ambient-works))))
   =>
   (assert (propozycja (krok ?k) (reakcja gotow-na-klasyke))))

(defrule pytaj-o-massive-attack-mezzanine
   (logical (polecony (krok ?k) (album massive-attack-mezzanine))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat massive-attack-mezzanine) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--massive-attack-mezzanine--klimat-buriala-byl-lepszy
   (logical (pytanie (krok ?k) (temat massive-attack-mezzanine))
            (not (polecony (album james-blake))))
   =>
   (assert (propozycja (krok ?k) (reakcja klimat-buriala-byl-lepszy))))

(defrule pytaj-o-james-blake
   (logical (polecony (krok ?k) (album james-blake))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat james-blake) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule pytaj-o-lone-galaxy-garden
   (logical (polecony (krok ?k) (album lone-galaxy-garden))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat lone-galaxy-garden) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--lone-galaxy-garden--las-deszczowy-ale-mniej-szalony
   (logical (pytanie (krok ?k) (temat lone-galaxy-garden))
            (not (polecony (album fsol-lifeforms))))
   =>
   (assert (propozycja (krok ?k) (reakcja las-deszczowy-ale-mniej-szalony))))

(defrule zaproponuj--lone-galaxy-garden--dziwne-wokale-i-perkusja
   (logical (pytanie (krok ?k) (temat lone-galaxy-garden))
            (not (polecony (album machinedrum-rooms))))
   =>
   (assert (propozycja (krok ?k) (reakcja dziwne-wokale-i-perkusja))))

(defrule pytaj-o-fsol-lifeforms
   (logical (polecony (krok ?k) (album fsol-lifeforms))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat fsol-lifeforms) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--fsol-lifeforms--gotow-na-ambient
   (logical (pytanie (krok ?k) (temat fsol-lifeforms))
            (not (polecony (album global-communication))))
   =>
   (assert (propozycja (krok ?k) (reakcja gotow-na-ambient))))

(defrule pytaj-o-fsol-accelerator
   (logical (polecony (krok ?k) (album fsol-accelerator))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat fsol-accelerator) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--fsol-accelerator--wiecej
   (logical (pytanie (krok ?k) (temat fsol-accelerator))
            (not (polecony (album fsol-lifeforms))))
   =>
   (assert (propozycja (krok ?k) (reakcja wiecej))))

(defrule zaproponuj--fsol-accelerator--jak-pod-wplywem
   (logical (pytanie (krok ?k) (temat fsol-accelerator))
            (not (polecony (album shpongle))))
   =>
   (assert (propozycja (krok ?k) (reakcja jak-pod-wplywem))))

(defrule zaproponuj--fsol-accelerator--szybka-mocna-perkusja
   (logical (pytanie (krok ?k) (temat fsol-accelerator))
            (not (polecony (album goldie-timeless))))
   =>
   (assert (propozycja (krok ?k) (reakcja szybka-mocna-perkusja))))

(defrule pytaj-o-venetian-snares
   (logical (polecony (krok ?k) (album venetian-snares))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat venetian-snares) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--venetian-snares--spokojniejsza-perkusja
   (logical (pytanie (krok ?k) (temat venetian-snares))
            (not (polecony (album kashiwa-daisuke))))
   =>
   (assert (propozycja (krok ?k) (reakcja spokojniejsza-perkusja))))

(defrule pytaj-o-shpongle
   (logical (polecony (krok ?k) (album shpongle))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat shpongle) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--shpongle--szybka-mocna-perkusja
   (logical (pytanie (krok ?k) (temat shpongle))
            (not (polecony (album goldie-timeless))))
   =>
   (assert (propozycja (krok ?k) (reakcja szybka-mocna-perkusja))))

(defrule zaproponuj--shpongle--duza-kolekcja-do-tanca
   (logical (pytanie (krok ?k) (temat shpongle))
            (not (polecony (album northern-exposure))))
   =>
   (assert (propozycja (krok ?k) (reakcja duza-kolekcja-do-tanca))))

(defrule pytaj-o-goldie-timeless
   (logical (polecony (krok ?k) (album goldie-timeless))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat goldie-timeless) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--goldie-timeless--mrozne-pustkowie
   (logical (pytanie (krok ?k) (temat goldie-timeless))
            (not (polecony (album northern-exposure))))
   =>
   (assert (propozycja (krok ?k) (reakcja mrozne-pustkowie))))

(defrule pytaj-o-orbital-brown-album
   (logical (polecony (krok ?k) (album orbital-brown-album))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat orbital-brown-album) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--orbital-brown-album--podobal-sie-halcyon
   (logical (pytanie (krok ?k) (temat orbital-brown-album))
            (not (polecony (album global-communication))))
   =>
   (assert (propozycja (krok ?k) (reakcja podobal-sie-halcyon))))

(defrule zaproponuj--orbital-brown-album--nie-chce-przestac-tanczyc
   (logical (pytanie (krok ?k) (temat orbital-brown-album))
            (not (polecony (album daft-punk-discovery))))
   =>
   (assert (propozycja (krok ?k) (reakcja nie-chce-przestac-tanczyc))))

(defrule zaproponuj--orbital-brown-album--mniej-melodii-bardziej-subtelnie
   (logical (pytanie (krok ?k) (temat orbital-brown-album))
            (not (polecony (album villalobos-alcachofa))))
   =>
   (assert (propozycja (krok ?k) (reakcja mniej-melodii-bardziej-subtelnie))))

(defrule zaproponuj--orbital-brown-album--polaczyc-ambient-z-tanecznym
   (logical (pytanie (krok ?k) (temat orbital-brown-album))
            (not (polecony (album jon-hopkins-immunity))))
   =>
   (assert (propozycja (krok ?k) (reakcja polaczyc-ambient-z-tanecznym))))

(defrule pytaj-o-brian-eno-ambient-2
   (logical (polecony (krok ?k) (album brian-eno-ambient-2))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat brian-eno-ambient-2) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--brian-eno-ambient-2--za-gesty-album
   (logical (pytanie (krok ?k) (temat brian-eno-ambient-2))
            (not (polecony (album brian-eno-ambient-1))))
   =>
   (assert (propozycja (krok ?k) (reakcja za-gesty-album))))

(defrule zaproponuj--brian-eno-ambient-2--polaczyc-ambient-z-tanecznym
   (logical (pytanie (krok ?k) (temat brian-eno-ambient-2))
            (not (polecony (album jon-hopkins-immunity))))
   =>
   (assert (propozycja (krok ?k) (reakcja polaczyc-ambient-z-tanecznym))))

(defrule pytaj-o-brian-eno-ambient-1
   (logical (polecony (krok ?k) (album brian-eno-ambient-1))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat brian-eno-ambient-1) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule pytaj-o-jon-hopkins-immunity
   (logical (polecony (krok ?k) (album jon-hopkins-immunity))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat jon-hopkins-immunity) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--jon-hopkins-immunity--pianino-bez-ciezkich-fragmentow
   (logical (pytanie (krok ?k) (temat jon-hopkins-immunity))
            (not (polecony (album helios-eingya))))
   =>
   (assert (propozycja (krok ?k) (reakcja pianino-bez-ciezkich-fragmentow))))

(defrule zaproponuj--jon-hopkins-immunity--ciezsze-fragmenty
   (logical (pytanie (krok ?k) (temat jon-hopkins-immunity))
            (not (polecony (album daft-punk-discovery))))
   =>
   (assert (propozycja (krok ?k) (reakcja ciezsze-fragmenty))))

(defrule pytaj-o-helios-eingya
   (logical (polecony (krok ?k) (album helios-eingya))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat helios-eingya) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule pytaj-o-daft-punk-discovery
   (logical (polecony (krok ?k) (album daft-punk-discovery))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat daft-punk-discovery) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule zaproponuj--daft-punk-discovery--bardziej-plemiennie
   (logical (pytanie (krok ?k) (temat daft-punk-discovery))
            (not (polecony (album shpongle))))
   =>
   (assert (propozycja (krok ?k) (reakcja bardziej-plemiennie))))

(defrule zaproponuj--daft-punk-discovery--brudniej
   (logical (pytanie (krok ?k) (temat daft-punk-discovery))
            (not (polecony (album justice-cross))))
   =>
   (assert (propozycja (krok ?k) (reakcja brudniej))))

(defrule zaproponuj--daft-punk-discovery--duza-kolekcja-do-tanca
   (logical (pytanie (krok ?k) (temat daft-punk-discovery))
            (not (polecony (album northern-exposure))))
   =>
   (assert (propozycja (krok ?k) (reakcja duza-kolekcja-do-tanca))))

(defrule zaproponuj--daft-punk-discovery--nie-chce-przestac-tanczyc
   (logical (pytanie (krok ?k) (temat daft-punk-discovery))
            (not (polecony (album orbital-brown-album))))
   =>
   (assert (propozycja (krok ?k) (reakcja nie-chce-przestac-tanczyc))))

(defrule pytaj-o-justice-cross
   (logical (polecony (krok ?k) (album justice-cross))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat justice-cross) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule pytaj-o-northern-exposure
   (logical (polecony (krok ?k) (album northern-exposure))
            (not (ocena (krok ?k))))
   =>
   (assert (pytanie (krok ?k) (temat northern-exposure) (rodzaj ocena-albumu) (opcje to-jest-to))))

(defrule brak-nowych-propozycji
   (logical (pytanie (krok ?k) (rodzaj ocena-albumu))
            (not (propozycja (krok ?k))))
   =>
   (assert (koniec-sciezki (krok ?k))))

(defrule wniosek-koncowy
   (logical (polecony (krok ?k) (album ?album))
            (ocena (krok ?k) (reakcja to-jest-to)))
   =>
   (assert (wniosek (krok ?k) (album ?album))))
