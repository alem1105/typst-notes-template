#import "../template/lib.typ": *

= Paragrafi e titoli in linea <cap:2>

Il corpo del testo del template è giustificato su entrambi i lati, con interlinea ampia e rientro della prima riga di `1.5em`. Per convenzione del template il primo paragrafo dopo un titolo di capitolo o di sezione non è rientrato; i paragrafi successivi, e quelli interni agli ambienti, hanno il rientro alla prima riga.

== Paragrafo con titolo in linea

#paragrafo[Titolo in linea][
  Il comando `paragrafo` produce un paragrafo con il titolo in grassetto sulla stessa riga del testo, come `\paragraph` di LaTeX. Il corpo può contenere più paragrafi: il secondo avrà il rientro alla prima riga.

  Questo è il secondo paragrafo dello stesso `paragrafo`: comincia rientrato e resta all'interno del blocco.
]

```typ
#paragrafo[Titolo in linea][
  Testo del paragrafo. Se il corpo contiene una riga vuota,
  il paragrafo successivo avrà il rientro.
]
```

Il titolo è obbligatorio; il corpo tra parentesi quadre può contenere testo, formule, elenchi e altri elementi. La spaziatura e il rientro dei paragrafi si regolano in `book(...)`, nella libreria `template/lib.typ`, come descritto nel #link(<cap:7>)[capitolo 7].
