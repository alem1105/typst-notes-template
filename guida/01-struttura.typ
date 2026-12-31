#import "../template/lib.typ": *

= Struttura del documento, copertina e indice <cap:1>

Ogni documento del template inizia con `#import "template/lib.typ": *` e con lo show rule `#show: book.with(...)`, che applica a tutto il documento le impostazioni di `book`. Dopo `book.with(...)` si scrivono i capitoli con i titoli, oppure si includono i file della cartella `chapters/`.

== Metadati della copertina

La copertina mostra solo corso, titolo e autore. La data è facoltativa e compare sotto l'autore solo se la imposti.

```typ
#import "template/lib.typ": *

#show: book.with(
  title: "Appunti di Analisi Matematica I",
  course: "Corso di Laurea in Matematica",
  author: "Nome Cognome",
  // Opzionali:
  // date: "Anno accademico 2026/2027",
)

#include "chapters/01-insiemi-funzioni.typ"
```

Tutti i parametri di `book(...)` sono riassunti nella tabella seguente.

#tabella(
  colonne: (auto, auto, 1fr),
  intestazioni: ([Parametro], [Predefinito], [Significato]),
  righe: (
    ([`title`], [`none`], [Titolo in copertina e nei metadati del PDF.]),
    ([`course`], [`none`], [Corso, in maiuscoletto spaziato in copertina.]),
    ([`author`], [`none`], [Nome e cognome dell'autore.]),
    ([`date`], [`none`], [Riga facoltativa sotto l'autore.]),
    ([`toc`], [`true`], [Mostra o nasconde l'indice.]),
    ([`toc-depth`], [`3`], [Livelli massimi nell'indice: 1, 2 o 3.]),
    ([`twoside`], [`true`], [Impaginazione fronte-retro con pagine bianche di raccordo.]),
    ([`paper`], [`"a4"`], [Formato della pagina.]),
    ([`font-size`], [`10.5pt`], [Dimensione del corpo del testo.]),
  ),
  didascalia: [Parametri della funzione `book(...)`.],
  etichetta: "g:tab-book",
  allineamento: (left + horizon, left + horizon, left + horizon),
)

Se `twoside: true`, la copertina e l'indice stanno su pagine dispari e i capitoli iniziano su pagina dispari, inserendo automaticamente un'eventuale pagina bianca. L'indice usa numeri romani (`i`, `ii`, ...); il testo principale riparte da `1`. Le pagine di apertura capitolo hanno il numero centrato in basso e nessuna testata; le altre hanno il numero esterno e la testata corrente. Con `twoside: false` i margini sono simmetrici e non vengono inserite pagine bianche.

== Capitoli, sezioni e sottosezioni

I titoli usano i livelli standard di Typst: `=` per il capitolo, `==` per la sezione e `===` per la sottosezione. La funzione `book(...)` imposta aspetto, numerazione e voci nell'indice in base a `toc-depth`. All'inizio di ogni capitolo i contatori di ambienti, equazioni, figure e tabelle ripartono da zero: il primo teorema del #link(<cap:2>)[capitolo 2] sarà `Teorema 2.1`, la prima equazione `(2.1)` e così via.

== Capitolo senza numero

Per un capitolo che non deve comparire nella numerazione, come una premessa o una conclusione, si usa `capitolo-senza-numero`. Nell'indice appare senza numero; i contatori restano fermi finché non inizia un capitolo numerato.

```typ
#capitolo-senza-numero[Premessa]

Testo del capitolo non numerato.
```

Questa guida stessa apre con un capitolo non numerato, «Come usare questa guida»; nell'indice non ha numero e la sua pagina compare come `1`.

== Indice, pagine e numerazione

L'indice è generato automaticamente da `book(...)` con `outline(...)`. Le voci di primo livello sono in grassetto e leggermente distanziate. Per non mostrare l'indice si imposta `toc: false`; per limitarlo a capitoli e sezioni si usa `toc-depth: 2`. La profondità predefinita è `3`.

```typ
#show: book.with(
  title: "Appunti",
  course: "Corso",
  author: "Nome Cognome",
  toc: false,       // niente indice
  // toc-depth: 2,  // oppure indice limitato a capitoli e sezioni
)
```

Le intestazioni correnti mostrano il nome della sezione sulle pagine dispari e quello del capitolo sulle pagine pari (o del capitolo quando non c'è ancora una sezione); sulle pagine di apertura capitolo non c'è intestazione. Queste impostazioni sono tutte controllate da `book(...)` nella libreria `template/lib.typ`.
