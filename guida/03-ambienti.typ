#import "../template/lib.typ": *

= Ambienti numerati e riferimenti <cap:3>

Il template offre otto ambienti numerati: `teorema`, `proposizione`, `lemma`, `corollario`, `definizione`, `esempio`, `osservazione` ed `esercizio`. Tutti si numerano per capitolo (`Teorema 3.1`, `Definizione 3.2`, ...), ripartono da zero all'inizio di ogni capitolo e possono essere etichettati per essere richiamati con `@etichetta`.

La sintassi è uniforme:

```typ
#teorema(nome: [Titolo facoltativo], etichetta: "teo:esempio")[
  Corpo del teorema.
]

#definizione(etichetta: "def:esempio")[
  Corpo della definizione, senza titolo.
]
```

`nome:` e `etichetta:` sono entrambi facoltativi; il corpo è il contenuto tra parentesi quadre. Se `nome:` è presente compare tra parentesi dopo il numero; se `etichetta:` è presente l'ambiente diventa riferibile con `@etichetta`. I teoremi, le proposizioni, i lemmi e i corollari hanno il corpo in corsivo; definizioni, esempi ed esercizi in tondo; le osservazioni hanno il titolo in linea.

== Tutti gli ambienti in uso

#teorema(nome: [Teorema di Pitagora], etichetta: "g:teorema")[
  In un triangolo rettangolo di cateti $a$ e $b$ e ipotenusa $c$ vale
  $ a^2 + b^2 = c^2. $
]

#proposizione(nome: [Somma di pari e dispari], etichetta: "g:proposizione")[
  La somma di un numero pari e di un numero dispari è dispari.
]

#lemma(nome: [Transitività dell'ordine], etichetta: "g:lemma")[
  Se $a <= b$ e $b <= c$, allora $a <= c$.
]

#corollario(nome: [Conseguenza immediata], etichetta: "g:corollario")[
  Se $a <= b$, allora $a + c <= b + c$ per ogni $c in RR$.
]

#definizione(nome: [Numero pari], etichetta: "g:definizione")[
  Un numero intero $n$ è *pari* se esiste $k in ZZ$ tale che $n = 2k$.
]

#esempio(nome: [Un numero pari], etichetta: "g:esempio")[
  Poiché $14 = 2 times 7$, il numero $14$ è pari.
]

#osservazione(etichetta: "g:osservazione")[
  Il corpo delle osservazioni comincia sulla stessa riga del titolo. Il parametro `nome:` è facoltativo anche qui.
]

#esercizio(nome: [Verifica rapida], etichetta: "g:esercizio")[
  Dimostrare che la somma di due numeri pari è pari.
]

== Sintassi dei singoli ambienti

```typ
#teorema(nome: [...], etichetta: "g:teorema")[ ... ]
#proposizione(nome: [...], etichetta: "g:proposizione")[ ... ]
#lemma(nome: [...], etichetta: "g:lemma")[ ... ]
#corollario(nome: [...], etichetta: "g:corollario")[ ... ]
#definizione(nome: [...], etichetta: "g:definizione")[ ... ]
#esempio(nome: [...], etichetta: "g:esempio")[ ... ]
#osservazione[ ... ]
#esercizio(nome: [...], etichetta: "g:esercizio")[ ... ]
```

#tabella(
  colonne: (auto, auto, auto),
  intestazioni: ([Ambiente], [Corpo], [Titolo]),
  righe: (
    ([`teorema`, `proposizione`, `lemma`, `corollario`], [corsivo], [separato, sotto il titolo]),
    ([`definizione`, `esempio`, `esercizio`], [tondo], [separato, sotto il titolo]),
    ([`osservazione`], [tondo], [in linea, sulla stessa riga]),
  ),
  didascalia: [Stile del corpo e posizione del titolo nei diversi ambienti.],
  allineamento: (left + horizon, left + horizon, left + horizon),
)

== Riferimenti con `@`

Per citare un ambiente nel testo si usa il suo nome con `@`. Per esempio, il @g:teorema afferma che $a^2 + b^2 = c^2$; la @g:definizione chiarisce che cosa significhi «pari»; il @g:lemma è una proprietà elementare dell'ordine; il @g:corollario ne è una conseguenza; l'@g:esempio mostra un caso concreto; l'@g:esercizio propone una verifica. Anche la @g:proposizione e l'@g:osservazione sono collegamenti cliccabili nel PDF.

```typ
Come afferma il @g:teorema, e come ricorda la @g:definizione, ...

Vedi anche l'@g:esercizio.
```

I riferimenti agli ambienti numerati vengono calcolati sulla posizione dell'ambiente bersaglio: funzionano quindi anche se l'ambiente si trova in un altro capitolo o in una pagina successiva a quella del riferimento. Le etichette possono essere qualsiasi stringa senza spazi; per evitare collisioni è consigliabile usare i prefissi `teo:`, `prop:`, `lem:`, `cor:`, `def:`, `es:`, `oss:` ed `eserc:`.
