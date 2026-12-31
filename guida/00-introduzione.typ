#import "../template/lib.typ": *

#capitolo-senza-numero[Come usare questa guida]

Questa guida raccoglie soltanto gli elementi messi a disposizione da `template/lib.typ`: la funzione `book(...)` per impostare copertina, indice e impaginazione; gli ambienti numerati e riferibili; dimostrazioni, soluzioni, figure, tabelle, riquadri, paragrafi ed equazioni. Le funzionalità già incluse in Typst non vengono descritte qui.

Ogni elemento viene mostrato *in uso* nel PDF e accompagnato da un blocco di codice con la sintassi esatta da copiare.

#paragrafo[Convenzioni][
  I parametri indicati come facoltativi possono essere omessi. Per gli ambienti numerati, `nome:` aggiunge un titolo tra parentesi dopo il numero, mentre `etichetta:` permette di richiamare l'ambiente nel testo con `@nome-etichetta`. Per convenzione usiamo i prefissi `teo:`, `prop:`, `lem:`, `cor:`, `def:`, `es:`, `oss:`, `eserc:`, `fig:`, `tab:` ed `eq:`.
]

#paragrafo[Un esempio di riferimento][
  I riferimenti puntano all'elemento effettivo, non alla posizione in cui vengono scritti. Per esempio, @g:eq-seno si trova più avanti, nel #link(<cap:6>)[capitolo 6], ma qui viene già indicata con il suo numero corretto. Lo stesso vale per @g:figura e per la @g:tabella.
]

#riquadro(titolo: [Questa guida è un documento del template])[
  Copertina, indice, intestazioni, ambienti, paragrafi, riquadri, figure, tabelle ed equazioni di questa guida sono prodotti dallo stesso `template/lib.typ`. Puoi aprire `guida.typ` e i file nella cartella `guida/` come esempio completo aggiuntivo.
]

#paragrafo[Struttura della guida][
  Il #link(<cap:1>)[capitolo 1] descrive `book(...)`, copertina, indice e struttura del documento; il #link(<cap:2>)[capitolo 2] tratta `paragrafo`; i #link(<cap:3>)[capitoli 3]–#link(<cap:4>)[4] coprono ambienti numerati, dimostrazioni, soluzioni e riquadri. Il #link(<cap:5>)[capitolo 5] tratta figure e tabelle, il #link(<cap:6>)[capitolo 6] le equazioni e il #link(<cap:7>)[capitolo 7] la personalizzazione della libreria. Il #link(<cap:8>)[capitolo 8] è un riepilogo tabellare di tutti i comandi del template.
]
