(defrule start--lubie-rock
   (logical (ocena (krok 0) (reakcja lubie-rock)))
   =>
   (assert (polecony (krok 1) (album radiohead-ok-computer) (powod lubie-rock))))

(defrule start--lubie-rap
   (logical (ocena (krok 0) (reakcja lubie-rap)))
   =>
   (assert (polecony (krok 1) (album kanye-west-808s) (powod lubie-rap))))

(defrule start--zaczynam-od-discovery
   (logical (ocena (krok 0) (reakcja zaczynam-od-discovery)))
   =>
   (assert (polecony (krok 1) (album daft-punk-discovery) (powod zaczynam-od-discovery))))

(defrule radiohead-ok-computer--to-wciaz-zwykly-rock
   (logical (polecony (krok ?k) (album radiohead-ok-computer))
            (ocena (krok ?k) (reakcja to-wciaz-zwykly-rock)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album radiohead-kid-a) (powod to-wciaz-zwykly-rock))))

(defrule radiohead-kid-a--nawet-to-za-duzo-elektroniki
   (logical (polecony (krok ?k) (album radiohead-kid-a))
            (ocena (krok ?k) (reakcja nawet-to-za-duzo-elektroniki)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album godspeed-lift-your-skinny-fists) (powod nawet-to-za-duzo-elektroniki))))

(defrule radiohead-kid-a--wiecej-bitow-i-piskow
   (logical (polecony (krok ?k) (album radiohead-kid-a))
            (ocena (krok ?k) (reakcja wiecej-bitow-i-piskow)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album autechre-amber) (powod wiecej-bitow-i-piskow))))

(defrule radiohead-kid-a--jeszcze-nie-bez-gitar
   (logical (polecony (krok ?k) (album radiohead-kid-a))
            (ocena (krok ?k) (reakcja jeszcze-nie-bez-gitar)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album darkside-psychic) (powod jeszcze-nie-bez-gitar))))

(defrule radiohead-kid-a--wiecej-elektroniki-z-wokalem
   (logical (polecony (krok ?k) (album radiohead-kid-a))
            (ocena (krok ?k) (reakcja wiecej-elektroniki-z-wokalem)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album the-knife-silent-shout) (powod wiecej-elektroniki-z-wokalem))))

(defrule godspeed-lift-your-skinny-fists--elektronika-z-narastaniem
   (logical (polecony (krok ?k) (album godspeed-lift-your-skinny-fists))
            (ocena (krok ?k) (reakcja elektronika-z-narastaniem)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album fuck-buttons-tarot-sport) (powod elektronika-z-narastaniem))))

(defrule godspeed-lift-your-skinny-fists--duzo-bardziej-minimalistycznie
   (logical (polecony (krok ?k) (album godspeed-lift-your-skinny-fists))
            (ocena (krok ?k) (reakcja duzo-bardziej-minimalistycznie)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album neu) (powod duzo-bardziej-minimalistycznie))))

(defrule godspeed-lift-your-skinny-fists--postrockowa-struktura-i-rozmach
   (logical (polecony (krok ?k) (album godspeed-lift-your-skinny-fists))
            (ocena (krok ?k) (reakcja postrockowa-struktura-i-rozmach)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album kashiwa-daisuke) (powod postrockowa-struktura-i-rozmach))))

(defrule the-knife-silent-shout--za-dziwne
   (logical (polecony (krok ?k) (album the-knife-silent-shout))
            (ocena (krok ?k) (reakcja za-dziwne)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album darkside-psychic) (powod za-dziwne))))

(defrule the-knife-silent-shout--bez-wokalu-i-bardziej-skupione
   (logical (polecony (krok ?k) (album the-knife-silent-shout))
            (ocena (krok ?k) (reakcja bez-wokalu-i-bardziej-skupione)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album tokimonsta-midnight-menu) (powod bez-wokalu-i-bardziej-skupione))))

(defrule darkside-psychic--gotow-porzucic-gitary
   (logical (polecony (krok ?k) (album darkside-psychic))
            (ocena (krok ?k) (reakcja gotow-porzucic-gitary)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album james-blake) (powod gotow-porzucic-gitary))))

(defrule darkside-psychic--gotow-na-elektronike
   (logical (polecony (krok ?k) (album darkside-psychic))
            (ocena (krok ?k) (reakcja gotow-na-elektronike)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album nicolas-jaar) (powod gotow-na-elektronike))))

(defrule darkside-psychic--dokad-dalej
   (logical (polecony (krok ?k) (album darkside-psychic))
            (ocena (krok ?k) (reakcja dokad-dalej)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album bonobo-black-sands) (powod dokad-dalej))))

(defrule nicolas-jaar--bardziej-skupione-na-wokalu
   (logical (polecony (krok ?k) (album nicolas-jaar))
            (ocena (krok ?k) (reakcja bardziej-skupione-na-wokalu)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album james-blake) (powod bardziej-skupione-na-wokalu))))

(defrule nicolas-jaar--za-geste-i-za-melodyjne
   (logical (polecony (krok ?k) (album nicolas-jaar))
            (ocena (krok ?k) (reakcja za-geste-i-za-melodyjne)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album villalobos-alcachofa) (powod za-geste-i-za-melodyjne))))

(defrule bonobo-black-sands--bardziej-na-luzie
   (logical (polecony (krok ?k) (album bonobo-black-sands))
            (ocena (krok ?k) (reakcja bardziej-na-luzie)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album tycho-dive) (powod bardziej-na-luzie))))

(defrule tycho-dive--jak-film-z-lat-80
   (logical (polecony (krok ?k) (album tycho-dive))
            (ocena (krok ?k) (reakcja jak-film-z-lat-80)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album boards-of-canada) (powod jak-film-z-lat-80))))

(defrule boards-of-canada--bardziej-elektrycznie
   (logical (polecony (krok ?k) (album boards-of-canada))
            (ocena (krok ?k) (reakcja bardziej-elektrycznie)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album aphex-twin-ambient-works) (powod bardziej-elektrycznie))))

(defrule aphex-twin-ambient-works--brzmi-staro-cos-nowszego
   (logical (polecony (krok ?k) (album aphex-twin-ambient-works))
            (ocena (krok ?k) (reakcja brzmi-staro-cos-nowszego)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album flying-lotus-cosmogramma) (powod brzmi-staro-cos-nowszego))))

(defrule aphex-twin-drukqs--bez-perkusji
   (logical (polecony (krok ?k) (album aphex-twin-drukqs))
            (ocena (krok ?k) (reakcja bez-perkusji)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album klaus-schulze-timewind) (powod bez-perkusji))))

(defrule aphex-twin-drukqs--dodac-rowny-bit
   (logical (polecony (krok ?k) (album aphex-twin-drukqs))
            (ocena (krok ?k) (reakcja dodac-rowny-bit)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album the-orb-ultraworld) (powod dodac-rowny-bit))))

(defrule aphex-twin-drukqs--jeszcze-dziksze-bity
   (logical (polecony (krok ?k) (album aphex-twin-drukqs))
            (ocena (krok ?k) (reakcja jeszcze-dziksze-bity)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album machinedrum-rooms) (powod jeszcze-dziksze-bity))))

(defrule autechre-amber--wiecej-takiej-elektroniki
   (logical (polecony (krok ?k) (album autechre-amber))
            (ocena (krok ?k) (reakcja wiecej-takiej-elektroniki)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album aphex-twin-drukqs) (powod wiecej-takiej-elektroniki))))

(defrule fuck-buttons-tarot-sport--wiecej-ale-ciszej
   (logical (polecony (krok ?k) (album fuck-buttons-tarot-sport))
            (ocena (krok ?k) (reakcja wiecej-ale-ciszej)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album tangerine-dream-phaedra) (powod wiecej-ale-ciszej))))

(defrule neu--to-samo-ale-elektronicznie
   (logical (polecony (krok ?k) (album neu))
            (ocena (krok ?k) (reakcja to-samo-ale-elektronicznie)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album klaus-schulze-timewind) (powod to-samo-ale-elektronicznie))))

(defrule neu--wiecej-wplywow-elektroniki
   (logical (polecony (krok ?k) (album neu))
            (ocena (krok ?k) (reakcja wiecej-wplywow-elektroniki)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album gottsching-e2-e4) (powod wiecej-wplywow-elektroniki))))

(defrule kashiwa-daisuke--glitchowa-perkusja
   (logical (polecony (krok ?k) (album kashiwa-daisuke))
            (ocena (krok ?k) (reakcja glitchowa-perkusja)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album autechre-amber) (powod glitchowa-perkusja))))

(defrule kashiwa-daisuke--bardziej-ambientowe-fragmenty
   (logical (polecony (krok ?k) (album kashiwa-daisuke))
            (ocena (krok ?k) (reakcja bardziej-ambientowe-fragmenty)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album tangerine-dream-phaedra) (powod bardziej-ambientowe-fragmenty))))

(defrule tangerine-dream-phaedra--krocej-i-beztrosko
   (logical (polecony (krok ?k) (album tangerine-dream-phaedra))
            (ocena (krok ?k) (reakcja krocej-i-beztrosko)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album mort-garson-plantasia) (powod krocej-i-beztrosko))))

(defrule tangerine-dream-phaedra--wiecej-ambientu
   (logical (polecony (krok ?k) (album tangerine-dream-phaedra))
            (ocena (krok ?k) (reakcja wiecej-ambientu)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album global-communication) (powod wiecej-ambientu))))

(defrule klaus-schulze-timewind--wiecej-perkusji
   (logical (polecony (krok ?k) (album klaus-schulze-timewind))
            (ocena (krok ?k) (reakcja wiecej-perkusji)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album autechre-amber) (powod wiecej-perkusji))))

(defrule klaus-schulze-timewind--dodac-rowny-bit
   (logical (polecony (krok ?k) (album klaus-schulze-timewind))
            (ocena (krok ?k) (reakcja dodac-rowny-bit)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album the-orb-ultraworld) (powod dodac-rowny-bit))))

(defrule gottsching-e2-e4--juz-w-pelni-elektronicznie
   (logical (polecony (krok ?k) (album gottsching-e2-e4))
            (ocena (krok ?k) (reakcja juz-w-pelni-elektronicznie)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album tangerine-dream-phaedra) (powod juz-w-pelni-elektronicznie))))

(defrule global-communication--jeszcze-wiecej-ambientu
   (logical (polecony (krok ?k) (album global-communication))
            (ocena (krok ?k) (reakcja jeszcze-wiecej-ambientu)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album brian-eno-ambient-2) (powod jeszcze-wiecej-ambientu))))

(defrule the-orb-ultraworld--troche-mniej-ambientu
   (logical (polecony (krok ?k) (album the-orb-ultraworld))
            (ocena (krok ?k) (reakcja troche-mniej-ambientu)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album fsol-accelerator) (powod troche-mniej-ambientu))))

(defrule machinedrum-rooms--perkusja-dziesiec-razy-mocniej
   (logical (polecony (krok ?k) (album machinedrum-rooms))
            (ocena (krok ?k) (reakcja perkusja-dziesiec-razy-mocniej)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album venetian-snares) (powod perkusja-dziesiec-razy-mocniej))))

(defrule flying-lotus-cosmogramma--to-samo-ale-w-dzungli
   (logical (polecony (krok ?k) (album flying-lotus-cosmogramma))
            (ocena (krok ?k) (reakcja to-samo-ale-w-dzungli)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album lone-galaxy-garden) (powod to-samo-ale-w-dzungli))))

(defrule kanye-west-808s--fajne-hiphopowe-bity
   (logical (polecony (krok ?k) (album kanye-west-808s))
            (ocena (krok ?k) (reakcja fajne-hiphopowe-bity)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album nujabes) (powod fajne-hiphopowe-bity))))

(defrule kanye-west-808s--prawdziwy-rap
   (logical (polecony (krok ?k) (album kanye-west-808s))
            (ocena (krok ?k) (reakcja prawdziwy-rap)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album girl-talk) (powod prawdziwy-rap))))

(defrule nujabes--bujne-organiczne-brzmienia
   (logical (polecony (krok ?k) (album nujabes))
            (ocena (krok ?k) (reakcja bujne-organiczne-brzmienia)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album bonobo-black-sands) (powod bujne-organiczne-brzmienia))))

(defrule nujabes--dziwniej-i-bardziej-koslawo
   (logical (polecony (krok ?k) (album nujabes))
            (ocena (krok ?k) (reakcja dziwniej-i-bardziej-koslawo)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album tokimonsta-midnight-menu) (powod dziwniej-i-bardziej-koslawo))))

(defrule girl-talk--wiecej-samplowania
   (logical (polecony (krok ?k) (album girl-talk))
            (ocena (krok ?k) (reakcja wiecej-samplowania)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album avalanches-since-i-left-you) (powod wiecej-samplowania))))

(defrule avalanches-since-i-left-you--sample-z-hiphopowym-klimatem
   (logical (polecony (krok ?k) (album avalanches-since-i-left-you))
            (ocena (krok ?k) (reakcja sample-z-hiphopowym-klimatem)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album dj-shadow-endtroducing) (powod sample-z-hiphopowym-klimatem))))

(defrule avalanches-since-i-left-you--mroczniej-i-smutniej
   (logical (polecony (krok ?k) (album avalanches-since-i-left-you))
            (ocena (krok ?k) (reakcja mroczniej-i-smutniej)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album burial-untrue) (powod mroczniej-i-smutniej))))

(defrule dj-shadow-endtroducing--wiecej-instrumentalnych-bitow
   (logical (polecony (krok ?k) (album dj-shadow-endtroducing))
            (ocena (krok ?k) (reakcja wiecej-instrumentalnych-bitow)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album nujabes) (powod wiecej-instrumentalnych-bitow))))

(defrule burial-untrue--radosniej-i-lzej
   (logical (polecony (krok ?k) (album burial-untrue))
            (ocena (krok ?k) (reakcja radosniej-i-lzej)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album tokimonsta-midnight-menu) (powod radosniej-i-lzej))))

(defrule burial-untrue--bez-sampli-mroczny-klimat
   (logical (polecony (krok ?k) (album burial-untrue))
            (ocena (krok ?k) (reakcja bez-sampli-mroczny-klimat)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album massive-attack-mezzanine) (powod bez-sampli-mroczny-klimat))))

(defrule tokimonsta-midnight-menu--jeszcze-dziwniej-i-bardziej-koslawo
   (logical (polecony (krok ?k) (album tokimonsta-midnight-menu))
            (ocena (krok ?k) (reakcja jeszcze-dziwniej-i-bardziej-koslawo)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album flying-lotus-cosmogramma) (powod jeszcze-dziwniej-i-bardziej-koslawo))))

(defrule tokimonsta-midnight-menu--te-bity-ale-mrocznie-i-operowo
   (logical (polecony (krok ?k) (album tokimonsta-midnight-menu))
            (ocena (krok ?k) (reakcja te-bity-ale-mrocznie-i-operowo)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album burial-untrue) (powod te-bity-ale-mrocznie-i-operowo))))

(defrule tokimonsta-midnight-menu--te-bity-ale-bardziej-kosmicznie
   (logical (polecony (krok ?k) (album tokimonsta-midnight-menu))
            (ocena (krok ?k) (reakcja te-bity-ale-bardziej-kosmicznie)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album boards-of-canada) (powod te-bity-ale-bardziej-kosmicznie))))

(defrule tokimonsta-midnight-menu--gotow-na-klasyke
   (logical (polecony (krok ?k) (album tokimonsta-midnight-menu))
            (ocena (krok ?k) (reakcja gotow-na-klasyke)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album aphex-twin-ambient-works) (powod gotow-na-klasyke))))

(defrule massive-attack-mezzanine--klimat-buriala-byl-lepszy
   (logical (polecony (krok ?k) (album massive-attack-mezzanine))
            (ocena (krok ?k) (reakcja klimat-buriala-byl-lepszy)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album james-blake) (powod klimat-buriala-byl-lepszy))))

(defrule lone-galaxy-garden--las-deszczowy-ale-mniej-szalony
   (logical (polecony (krok ?k) (album lone-galaxy-garden))
            (ocena (krok ?k) (reakcja las-deszczowy-ale-mniej-szalony)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album fsol-lifeforms) (powod las-deszczowy-ale-mniej-szalony))))

(defrule lone-galaxy-garden--dziwne-wokale-i-perkusja
   (logical (polecony (krok ?k) (album lone-galaxy-garden))
            (ocena (krok ?k) (reakcja dziwne-wokale-i-perkusja)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album machinedrum-rooms) (powod dziwne-wokale-i-perkusja))))

(defrule fsol-lifeforms--gotow-na-ambient
   (logical (polecony (krok ?k) (album fsol-lifeforms))
            (ocena (krok ?k) (reakcja gotow-na-ambient)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album global-communication) (powod gotow-na-ambient))))

(defrule fsol-accelerator--wiecej
   (logical (polecony (krok ?k) (album fsol-accelerator))
            (ocena (krok ?k) (reakcja wiecej)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album fsol-lifeforms) (powod wiecej))))

(defrule fsol-accelerator--jak-pod-wplywem
   (logical (polecony (krok ?k) (album fsol-accelerator))
            (ocena (krok ?k) (reakcja jak-pod-wplywem)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album shpongle) (powod jak-pod-wplywem))))

(defrule fsol-accelerator--szybka-mocna-perkusja
   (logical (polecony (krok ?k) (album fsol-accelerator))
            (ocena (krok ?k) (reakcja szybka-mocna-perkusja)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album goldie-timeless) (powod szybka-mocna-perkusja))))

(defrule venetian-snares--spokojniejsza-perkusja
   (logical (polecony (krok ?k) (album venetian-snares))
            (ocena (krok ?k) (reakcja spokojniejsza-perkusja)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album kashiwa-daisuke) (powod spokojniejsza-perkusja))))

(defrule shpongle--szybka-mocna-perkusja
   (logical (polecony (krok ?k) (album shpongle))
            (ocena (krok ?k) (reakcja szybka-mocna-perkusja)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album goldie-timeless) (powod szybka-mocna-perkusja))))

(defrule shpongle--duza-kolekcja-do-tanca
   (logical (polecony (krok ?k) (album shpongle))
            (ocena (krok ?k) (reakcja duza-kolekcja-do-tanca)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album northern-exposure) (powod duza-kolekcja-do-tanca))))

(defrule goldie-timeless--mrozne-pustkowie
   (logical (polecony (krok ?k) (album goldie-timeless))
            (ocena (krok ?k) (reakcja mrozne-pustkowie)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album northern-exposure) (powod mrozne-pustkowie))))

(defrule orbital-brown-album--podobal-sie-halcyon
   (logical (polecony (krok ?k) (album orbital-brown-album))
            (ocena (krok ?k) (reakcja podobal-sie-halcyon)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album global-communication) (powod podobal-sie-halcyon))))

(defrule orbital-brown-album--nie-chce-przestac-tanczyc
   (logical (polecony (krok ?k) (album orbital-brown-album))
            (ocena (krok ?k) (reakcja nie-chce-przestac-tanczyc)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album daft-punk-discovery) (powod nie-chce-przestac-tanczyc))))

(defrule orbital-brown-album--mniej-melodii-bardziej-subtelnie
   (logical (polecony (krok ?k) (album orbital-brown-album))
            (ocena (krok ?k) (reakcja mniej-melodii-bardziej-subtelnie)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album villalobos-alcachofa) (powod mniej-melodii-bardziej-subtelnie))))

(defrule orbital-brown-album--polaczyc-ambient-z-tanecznym
   (logical (polecony (krok ?k) (album orbital-brown-album))
            (ocena (krok ?k) (reakcja polaczyc-ambient-z-tanecznym)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album jon-hopkins-immunity) (powod polaczyc-ambient-z-tanecznym))))

(defrule brian-eno-ambient-2--za-gesty-album
   (logical (polecony (krok ?k) (album brian-eno-ambient-2))
            (ocena (krok ?k) (reakcja za-gesty-album)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album brian-eno-ambient-1) (powod za-gesty-album))))

(defrule brian-eno-ambient-2--polaczyc-ambient-z-tanecznym
   (logical (polecony (krok ?k) (album brian-eno-ambient-2))
            (ocena (krok ?k) (reakcja polaczyc-ambient-z-tanecznym)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album jon-hopkins-immunity) (powod polaczyc-ambient-z-tanecznym))))

(defrule jon-hopkins-immunity--pianino-bez-ciezkich-fragmentow
   (logical (polecony (krok ?k) (album jon-hopkins-immunity))
            (ocena (krok ?k) (reakcja pianino-bez-ciezkich-fragmentow)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album helios-eingya) (powod pianino-bez-ciezkich-fragmentow))))

(defrule jon-hopkins-immunity--ciezsze-fragmenty
   (logical (polecony (krok ?k) (album jon-hopkins-immunity))
            (ocena (krok ?k) (reakcja ciezsze-fragmenty)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album daft-punk-discovery) (powod ciezsze-fragmenty))))

(defrule daft-punk-discovery--bardziej-plemiennie
   (logical (polecony (krok ?k) (album daft-punk-discovery))
            (ocena (krok ?k) (reakcja bardziej-plemiennie)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album shpongle) (powod bardziej-plemiennie))))

(defrule daft-punk-discovery--brudniej
   (logical (polecony (krok ?k) (album daft-punk-discovery))
            (ocena (krok ?k) (reakcja brudniej)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album justice-cross) (powod brudniej))))

(defrule daft-punk-discovery--duza-kolekcja-do-tanca
   (logical (polecony (krok ?k) (album daft-punk-discovery))
            (ocena (krok ?k) (reakcja duza-kolekcja-do-tanca)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album northern-exposure) (powod duza-kolekcja-do-tanca))))

(defrule daft-punk-discovery--klasyczna-taneczna-elektronika
   (logical (polecony (krok ?k) (album daft-punk-discovery))
            (ocena (krok ?k) (reakcja klasyczna-taneczna-elektronika)))
   =>
   (assert (polecony (krok (+ ?k 1)) (album orbital-brown-album) (powod klasyczna-taneczna-elektronika))))
