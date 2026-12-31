#import "../template/lib.typ": *

= Riepilogo rapido dei comandi del template <cap:8>

La tabella seguente riassume tutti i comandi definiti in `template/lib.typ`.

== Comandi del template

#tabella(
  colonne: (auto, 1.15fr, 1.3fr),
  intestazioni: ([Comando], [Parametri], [Uso]),
  righe: (
    ([`book(...)`], [`title, course, author, date, toc, toc-depth, twoside, paper, font-size`], [Imposta copertina, indice, numerazione e layout.]),
    ([`teorema`, `proposizione`, `lemma`, `corollario`], [`nome: none, etichetta: none, corpo`], [Ambiente numerato per capitolo, corpo in corsivo.]),
    ([`definizione`, `esempio`, `esercizio`], [`nome: none, etichetta: none, corpo`], [Ambiente numerato per capitolo, corpo in tondo.]),
    ([`osservazione`], [`nome: none, etichetta: none, corpo`], [Ambiente numerato con titolo in linea e corpo in tondo.]),
    ([`dimostrazione`], [`nome: none, corpo`], [Blocco di dimostrazione con intestazione in corsivo e QED.]),
    ([`soluzione`], [`nome: none, corpo`], [Blocco di soluzione con intestazione in corsivo e QED.]),
    ([`figura`], [`contenuto, didascalia, etichetta, posizione`], [Figura con didascalia sotto e numero per capitolo.]),
    ([`tabella`], [`colonne, intestazioni, righe, didascalia, etichetta, posizione, allineamento`], [Tabella in stile `booktabs`, didascalia sopra e numero per capitolo.]),
    ([`paragrafo`], [`titolo, corpo`], [Paragrafo con titolo in grassetto in linea.]),
    ([`riquadro`], [`titolo: none, colore: accent, corpo`], [Blocco evidenziato con barra colorata.]),
    ([`equazione-senza-numero`], [`corpo`], [Formula in blocco centrata e non numerata.]),
    ([`capitolo-senza-numero`], [`titolo`], [Capitolo non numerato, visibile nell'indice senza numero.]),
  ),
  didascalia: [Comandi definiti in `template/lib.typ`.],
  allineamento: (left + horizon, left + horizon, left + horizon),
)

== Errori frequenti da evitare

#riquadro(titolo: [Da controllare], colore: rgb("#9a3412"))[
  - Ogni chiamata a una macro del template deve avere il cancetto: `#teorema[...]`, non `teorema[...]`.
  - Le etichette non contengono spazi: `"teo:unicita"`, non `"teo: unicità"`.
  - Un'etichetta `@eq:nome` deve essere stata definita con `<eq:nome>` dopo una formula in blocco; una figura o tabella con `etichetta:` diventa subito riferibile.
  - Le immagini vanno salvate in `assets/` e richiamate con `/assets/nome-file`, compilando con `--root .` o con gli script del progetto.
]

== Checklist per iniziare un documento nuovo

1. Modifica titolo, corso e autore in `main.typ`, nella chiamata a `book(...)`.
2. Crea i file dei capitoli in `chapters/`, ognuno con `#import "../template/lib.typ": *` e un titolo di primo livello `= ...`.
3. Aggiungi gli `#include "chapters/..."` in `main.typ`, nell'ordine desiderato.
4. Usa gli elementi del template descritti in questa guida; per i comandi di compilazione consulta il `README.md` del progetto.
