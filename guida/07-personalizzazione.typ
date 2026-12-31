#import "../template/lib.typ": *

= Personalizzare il template <cap:7>

Il comportamento globale della versione italiana si trova in `template/lib.typ`; quello della versione inglese in `english/template/lib.typ`. Questa libreria contiene esclusivamente le impostazioni e i comandi del template.

== Testo e paragrafi

La spaziatura del testo si regola in `book`:

```typ
set par(
  justify: true,
  leading: 0.65em,        // interlinea
  spacing: 0.75em,        // spazio tra paragrafi
  first-line-indent: (amount: 1.5em, all: false),
)
```

== Elenchi e liste di termini

Lo stile di elenchi puntati, elenchi numerati e liste di termini è definito in `book` con `set list`, `set enum` e `show terms`. I marcatori usano il colore d'accento; rientri, spaziatura e allineamento dei numeri si modificano in queste stesse regole. Nelle liste di termini il termine è in grassetto seguito da due punti e la descrizione è rientrata in una colonna dedicata.

== Colore d'accento

Il colore d'accento predefinito è `rgb("#23395d")`. Si può cambiare la variabile `accent` in cima alla libreria; il colore viene usato per titoli, link, citazioni e barre dei riquadri.

== Ambienti e riquadri

Per ambienti e riquadri si regolano `above:` e `below:` nei blocchi di `_render-env`, `dimostrazione`, `soluzione`, `paragrafo` e `riquadro` (in inglese `proof`, `solution`, `paragraph` e `callout`).

== Aggiungere un capitolo

Per aggiungere un capitolo agli appunti italiani:

```typ
// Creare chapters/05-nuovo-capitolo.typ con:
#import "../template/lib.typ": *

= Titolo del nuovo capitolo
Testo...

// In main.typ aggiungere, in fondo:
#include "chapters/05-nuovo-capitolo.typ"
```

Per la versione inglese il procedimento è lo stesso in `english/chapters/` e `english/main.typ`.
