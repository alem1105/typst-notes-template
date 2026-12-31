# Typst Notes Template

Template per appunti in stile LaTeX `book` scritto in Typst con versioni complete siano in italiano che in inglese.

A LaTeX `book`-style notes template written in Typst, with complete Italian and English versions.

## Repository layout

```text
.
├── README.md                   this file
├── CREDITS.md                  third-party credits and licence notices
├── .gitignore                  ignores generated PDFs
├── template/lib.typ            Italian template library
├── guida.typ, guida/           Italian guide source
├── en/
│   ├── template/lib.typ        English template library
│   └── guide.typ, guide/       English guide source
└── assets/parabola.svg         example figure shared by both versions
```

Generated PDFs are not tracked (see `.gitignore`); compile them locally. The Typst binary is not bundled either.

---

## 🇮🇹 IT

### Requisiti e font

Serve **Typst 0.15.1** o una versione compatibile installata nel sistema. Non è necessario installare font: Typst 0.15.1 include già **New Computer Modern** e **New Computer Modern Math**, usati per il testo e la matematica, e **DejaVu Sans Mono**, usato per il codice come font monospaziato standard. Chi preferisce il codice in New Computer Modern Mono può installarlo e indicarlo nella libreria.

### Compilazione

Dalla radice del repository:

```bash
typst compile --root . guida.typ guida.pdf
typst compile --root . en/guide.typ en/guide.pdf
```

Per ricompilare a ogni salvataggio sostituisci `compile` con `watch`.

### Usare il template

1. Crea un file `.typ`, importa il pacchetto e crea il primo blocco per i metadati:

   ```typ
    #import "template/lib.typ": *

    #show: book.with(
      title: "Appunti di Automi, Calcolabilità e Complessità",
      course: "Corso di Laurea in Informatica",
      author: "Nome Cognome",
    )
   ```

2. Usa gli elementi del template. Per esempio:

   ```typ
   #teorema(nome: [Unicità del limite], etichetta: "teo:unicita")[
     Se una successione converge, il suo limite è unico.
   ]

   #dimostrazione[
     Testo della dimostrazione.
   ]

   Come afferma il @teo:unicita, ...
   ```

   Gli altri comandi principali sono `proposizione`, `lemma`, `corollario`, `definizione`, `esempio`, `osservazione`, `esercizio`, `soluzione`, `figura`, `tabella`, `paragrafo`, `riquadro`, `capitolo-senza-numero` ed `equazione-senza-numero`.

3. Per consultare tutti gli elementi del template, compila `guida.typ`: `guida.pdf` è una guida completa con esempi e sintassi di ogni comando.

La libreria principale è `template/lib.typ`; qui si modificano spaziatura, titoli, margini, colori e ambienti.

---

## 🇬🇧 EN

### Requirements and fonts

Install **Typst 0.15.1** or a compatible version. No fonts need to be installed separately: Typst 0.15.1 already embeds **New Computer Modern** and **New Computer Modern Math**, used for text and mathematics, and **DejaVu Sans Mono**, used for code as a standard monospaced font. If you prefer code set in New Computer Modern Mono, install it and set it in the library.

### Compiling

From the repository root:

```bash
typst compile --root . guida.typ guida.pdf
typst compile --root . en/guide.typ en/guide.pdf
```

To rebuild on every save, replace `compile` with `watch`.

### Use the template

1. Create a `.typ` file, import the template and create the first block for the metadata:

   ```typ
    #import "template/lib.typ": *

    #show: book.with(
      title: "Appunti di Analisi Matematica I",
      course: "Corso di Laurea in Matematica",
      author: "Nome Cognome",
    )
   ```

2. Use the template elements, for example:

   ```typ
   #theorem(name: [Uniqueness of the limit], label: "thm:unique")[
     If a sequence converges, its limit is unique.
   ]

   #proof[
     Proof text.
   ]

   As @thm:unique states, ...
   ```

   Other main commands are `proposition`, `lemma`, `corollary`, `definition`, `example`, `remark`, `exercise`, `solution`, `figure`, `table`, `paragraph`, `callout`, `unnumbered-chapter` and `unnumbered-equation`. The `book(...)` function keeps the same parameters in both languages.

3. Build `en/guide.typ` for the complete English guide: `en/guide.pdf` documents every template command with examples and code.

The main library is `en/template/lib.typ`; spacing, headings, margins, colours and environments are configured there.

---

## Licenze e crediti / Licences and credits

- **Font**: testo e matematica usano New Computer Modern e New Computer Modern Math inclusi in Typst; il codice usa DejaVu Sans Mono, anch'esso incluso in Typst. Dettagli e licenze in `CREDITS.md`.
- **Typst**: il template richiede Typst, che non è incluso nel repository; dettagli in `CREDITS.md`.
- **Licenza del progetto / Project licence**: Licenza MIT; il testo completo è nel file `LICENSE`. / MIT License; the full text is in the `LICENSE` file..

Dettagli completi in [`CREDITS.md`](CREDITS.md).

⚠️ **Il template è fatto principalmente per essere utilizzato da me.** ⚠️
