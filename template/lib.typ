// ============================================================================
//  Appunti in stile LaTeX "book" — libreria del template per Typst
// ----------------------------------------------------------------------------
//  Esporta:
//    book(...)                 impostazioni generali, copertina, indice, pagine
//    teorema, proposizione, lemma, corollario, definizione, esempio,
//    osservazione, esercizio  ambienti numerati per capitolo (riferibili)
//    dimostrazione, soluzione dimostrazioni con QED
//    figura, tabella          figure e tabelle in stile booktabs
//    paragrafo                paragrafo con titolo in linea (come \paragraph)
//    riquadro                 riquadro evidenziato per note importanti
//    capitolo-senza-numero    capitolo non numerato (come \chapter*)
//
//  I font usati dal template (New Computer Modern e New Computer Modern Math)
//  sono inclusi in Typst 0.15.1; per il codice viene usato DejaVu Sans Mono,
//  anch'esso incluso in Typst come font monospaziato standard.
// ============================================================================

// ----------------------------------------------------------------------------
//  Colori e costanti interne
// ----------------------------------------------------------------------------
#let accent = rgb("#23395d")
#let _muted = luma(105)
#let _env-kinds = (
  "teorema",
  "proposizione",
  "lemma",
  "corollario",
  "definizione",
  "esempio",
  "osservazione",
  "esercizio",
)
// Anche figure e tabelle si numerano per capitolo, come in LaTeX book.
#let _float-kinds = (image, table)

// ----------------------------------------------------------------------------
//  Numerazione degli ambienti: capitolo.numero
// ----------------------------------------------------------------------------
#let _chapter-numbering(n) = context {
  let nums = counter(heading).get()
  let ch = if nums.len() > 0 { nums.first() } else { 0 }
  [#ch.#n]
}

// ----------------------------------------------------------------------------
//  Copertina minimale: corso, titolo, nome e cognome
// ----------------------------------------------------------------------------
#let _cover(title, course, author, date, font-size) = {
  set align(center)
  set par(justify: false, first-line-indent: 0pt, leading: 0.55em)
  set text(hyphenate: false)
  block(width: 100%, height: 100%, above: 0pt, below: 0pt, breakable: false)[
    #v(3.4cm)
    #if course != none {
      text(size: font-size + 1pt, tracking: 0.14em)[#upper(course)]
    }
    #v(1.5em)
    #line(length: 26%, stroke: 0.5pt + luma(95))
    #v(1.1em)
    #text(size: font-size * 2.55, weight: 700)[#title]
    #v(1.1em)
    #line(length: 26%, stroke: 0.5pt + luma(95))
    #v(1fr)
    #text(size: font-size + 2.5pt)[#author]
    #if date != none {
      v(0.45em)
      text(size: font-size, fill: _muted)[#date]
    }
    #v(2.2cm)
  ]
}

// ----------------------------------------------------------------------------
//  Ambienti numerati (figure di tipo personalizzato: sono riferibili con @)
// ----------------------------------------------------------------------------
#let _env-heading(it) = context {
  let nums = counter(heading).get()
  let ch = if nums.len() > 0 { nums.first() } else { 0 }
  let n = it.counter.get().first()
  let cap = if it.caption != none { it.caption.body } else { none }
  [#it.supplement #ch.#n#if cap != none [ (#cap)]]
}

#let _render-env(it, italic: false, runin: false) = {
  let head = _env-heading(it)
  if runin {
    block(width: 100%, above: 1em, below: 1em)[
      #set align(left)
      #text(weight: 700, head) #h(0.5em) #it.body
    ]
  } else {
    block(width: 100%, above: 1.05em, below: 1.05em)[
      #set align(left)
      #text(weight: 700, head)
      #v(0.32em, weak: false)
      #if italic { emph(it.body) } else { it.body }
    ]
  }
}

#let _numbered-env(kind, label-text, body, nome: none, etichetta: none) = {
  let f = figure(
    body,
    kind: kind,
    supplement: label-text,
    numbering: _chapter-numbering,
    caption: nome,
  )
  if etichetta != none { [#f #label(etichetta)] } else { f }
}

#let teorema(nome: none, etichetta: none, body) = _numbered-env("teorema", [Teorema], body, nome: nome, etichetta: etichetta)
#let proposizione(nome: none, etichetta: none, body) = _numbered-env("proposizione", [Proposizione], body, nome: nome, etichetta: etichetta)
#let lemma(nome: none, etichetta: none, body) = _numbered-env("lemma", [Lemma], body, nome: nome, etichetta: etichetta)
#let corollario(nome: none, etichetta: none, body) = _numbered-env("corollario", [Corollario], body, nome: nome, etichetta: etichetta)
#let definizione(nome: none, etichetta: none, body) = _numbered-env("definizione", [Definizione], body, nome: nome, etichetta: etichetta)
#let esempio(nome: none, etichetta: none, body) = _numbered-env("esempio", [Esempio], body, nome: nome, etichetta: etichetta)
#let osservazione(nome: none, etichetta: none, body) = _numbered-env("osservazione", [Osservazione], body, nome: nome, etichetta: etichetta)
#let esercizio(nome: none, etichetta: none, body) = _numbered-env("esercizio", [Esercizio], body, nome: nome, etichetta: etichetta)

// ----------------------------------------------------------------------------
//  Dimostrazioni e soluzioni (QED in stile amsthm)
// ----------------------------------------------------------------------------
#let _qed = box(width: 0.6em, height: 0.6em, stroke: 0.55pt + black, inset: 0pt)

#let dimostrazione(nome: none, body) = {
  let head = if nome == none { [Dimostrazione.] } else { [Dimostrazione #nome.] }
  block(width: 100%, above: 1em, below: 1em)[
    #emph(head) #h(0.45em) #body #h(1fr) #_qed
  ]
}

#let soluzione(nome: none, body) = {
  let head = if nome == none { [Soluzione.] } else { [Soluzione #nome.] }
  block(width: 100%, above: 1em, below: 1em)[
    #emph(head) #h(0.45em) #body #h(1fr) #_qed
  ]
}

// ----------------------------------------------------------------------------
//  Figure e tabelle
// ----------------------------------------------------------------------------
#let figura(contenuto, didascalia: none, etichetta: none, posizione: none) = {
  let f = figure(
    contenuto,
    caption: didascalia,
    kind: image,
    supplement: [Figura],
    numbering: _chapter-numbering,
    placement: posizione,
  )
  if etichetta != none { [#f #label(etichetta)] } else { f }
}

#let tabella(
  colonne: none,
  intestazioni: (),
  righe: (),
  didascalia: none,
  etichetta: none,
  posizione: none,
  allineamento: left + top,
) = {
  let cols = colonne
  if cols == none {
    let first = if intestazioni.len() > 0 {
      intestazioni
    } else if righe.len() > 0 {
      righe.first()
    } else {
      ()
    }
    cols = first.len()
  }

  // Regole orizzontali in stile booktabs: spessa, media, spessa.
  let children = ()
  children.push(table.hline(stroke: 1pt + black))
  if intestazioni.len() > 0 {
    children.push(table.header(..intestazioni.map(c => text(weight: 700, c))))
    children.push(table.hline(stroke: 0.55pt + black))
  }
  for r in righe {
    for c in r {
      children.push(c)
    }
  }
  children.push(table.hline(stroke: 1pt + black))

  let t = table(
    columns: cols,
    align: allineamento,
    inset: (x: 0.65em, y: 0.52em),
    stroke: none,
    ..children,
  )
  let f = figure(
    t,
    caption: didascalia,
    kind: table,
    supplement: [Tabella],
    numbering: _chapter-numbering,
    placement: posizione,
  )
  if etichetta != none { [#f #label(etichetta)] } else { f }
}

// ----------------------------------------------------------------------------
//  Paragrafo con titolo in linea (stile \paragraph di LaTeX)
// ----------------------------------------------------------------------------
#let paragrafo(titolo, body) = {
  block(width: 100%, above: 1.05em, below: 0.75em)[
    #text(weight: 700)[#titolo] #h(0.55em) #body
  ]
}

// ----------------------------------------------------------------------------
//  Riquadro evidenziato (per osservazioni importanti, formule chiave, ...)
// ----------------------------------------------------------------------------
#let riquadro(titolo: none, colore: accent, body) = {
  block(
    width: 100%,
    above: 1.15em,
    below: 1.15em,
    fill: colore.lighten(88%),
    stroke: (left: 2.2pt + colore),
    inset: (left: 0.9em, right: 0.8em, top: 0.75em, bottom: 0.75em),
    radius: 2pt,
  )[
    #if titolo != none {
      text(weight: 700, fill: colore.darken(10%))[#titolo]
      v(0.28em, weak: false)
    }
    #body
  ]
}

// ----------------------------------------------------------------------------
//  Equazione display senza numero (utile quando si vuole una formula centrata
//  ma non numerata, come \[ ... \] in LaTeX)
// ----------------------------------------------------------------------------
#let equazione-senza-numero(body) = math.equation(
  block: true,
  numbering: none,
  body,
)

// ----------------------------------------------------------------------------
//  Capitolo senza numero (come \chapter* di LaTeX)
// ----------------------------------------------------------------------------
#let capitolo-senza-numero(titolo) = heading(
  level: 1,
  numbering: none,
  outlined: true,
  titolo,
)

// ----------------------------------------------------------------------------
//  Funzione principale del template
// ----------------------------------------------------------------------------
#let book(
  title: none,
  course: none,
  author: none,
  date: none,
  toc: true,
  toc-depth: 3,
  twoside: true,
  paper: "a4",
  font-size: 10.5pt,
  body,
) = {
  // Metadati del PDF
  set document(
    title: if type(title) == str { title } else { none },
    author: if type(author) == str { (author,) } else { () },
  )

  // --------------------------------------------------------------------------
  //  Testo, paragrafi, matematica
  // --------------------------------------------------------------------------
  set text(
    font: "New Computer Modern",
    size: font-size,
    lang: "it",
    region: "IT",
    hyphenate: true,
    ligatures: true,
  )
  set par(
    justify: true,
    leading: 0.65em,
    spacing: 0.75em,
    first-line-indent: (amount: 1.5em, all: false),
  )
  // Le celle di tabella non vanno giustificate: evita spazi enormi nelle celle strette.
  show table.cell: set par(justify: false)
  show math.equation: set text(font: "New Computer Modern Math")
  set math.equation(
    numbering: (n) => context {
      let nums = counter(heading).get()
      let ch = if nums.len() > 0 { nums.first() } else { 0 }
      [(#ch.#n)]
    },
  )
  show raw: set text(
    font: "DejaVu Sans Mono",
    size: font-size - 2.5pt,
  )

  // Blocchi di codice: riquadro leggero con barra laterale
  show raw.where(block: true): it => block(
    width: 100%,
    fill: luma(247),
    stroke: (left: 2pt + luma(180)),
    inset: (left: 0.8em, right: 0.8em, top: 0.55em, bottom: 0.55em),
    radius: 2pt,
    above: 1.1em,
    below: 1.1em,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #it
  ]

  // Elenchi e liste di termini: marcatori nel colore d'accento, rientri e
  // spaziatura coerenti con il resto del documento.
  set list(
    marker: (
      text(fill: accent)[•],
      text(fill: accent)[–],
      text(fill: accent, "*"),
    ),
    indent: 0.9em,
    body-indent: 0.55em,
    spacing: 0.65em,
    marker-align: end,
  )
  set enum(
    numbering: n => text(fill: accent, weight: 700)[#n.],
    indent: 0.9em,
    body-indent: 0.55em,
    spacing: 0.65em,
    number-align: end,
  )
  show list: set par(leading: 0.45em)
  show enum: set par(leading: 0.45em)
  show terms: it => block(
    width: 100%,
    inset: (left: 0.9em),
    above: 0.65em,
    below: 0.65em,
  )[
    #set par(leading: 0.45em)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.65em,
      row-gutter: 0.65em,
      align: left + top,
      ..it.children.map(c => (strong[#c.term:], c.description)).flatten(),
    )
  ]

  // Link e riferimenti nel colore d'accento
  show link: set text(fill: accent)
  show cite: set text(fill: accent)

  // I riferimenti a figure, tabelle ed equazioni vengono calcolati sulla
  // posizione dell'elemento bersaglio (e non su quella del riferimento), così
  // il numero di capitolo resta corretto anche tra capitoli diversi o prima
  // del capitolo in cui l'elemento è definito.
  show ref: it => {
    let el = it.element
    let num = none
    if el != none and it.form == "normal" {
      let h = counter(heading).at(el.location())
      let ch = if h.len() > 0 { h.first() } else { 0 }
      if el.func() == figure {
        let n = el.counter.at(el.location()).first()
        num = [#el.supplement #ch.#n]
      } else if el.func() == math.equation {
        let n = counter(math.equation).at(el.location()).first()
        num = [Equazione (#ch.#n)]
      }
    }
    if num != none {
      link(el.location(), text(fill: accent, num))
    } else {
      [#set text(fill: accent)
      #it]
    }
  }

  // Didascalie di figure e tabelle
  show figure.caption: set text(size: font-size - 1pt)
  show figure.where(kind: table): set figure.caption(position: top)

  // --------------------------------------------------------------------------
  //  Dimostrazioni, definizioni, ... (stile amsthm)
  // --------------------------------------------------------------------------
  show figure.where(kind: "teorema"): it => _render-env(it, italic: true)
  show figure.where(kind: "proposizione"): it => _render-env(it, italic: true)
  show figure.where(kind: "lemma"): it => _render-env(it, italic: true)
  show figure.where(kind: "corollario"): it => _render-env(it, italic: true)
  show figure.where(kind: "definizione"): it => _render-env(it)
  show figure.where(kind: "esempio"): it => _render-env(it)
  show figure.where(kind: "osservazione"): it => _render-env(it, runin: true)
  show figure.where(kind: "esercizio"): it => _render-env(it)

  // --------------------------------------------------------------------------
  //  Titoli: capitoli, sezioni, sottosezioni (stile LaTeX book)
  // --------------------------------------------------------------------------
  set heading(
    numbering: (..nums) => if nums.len() <= 3 {
      numbering("1.1.1", ..nums)
    } else {
      none
    },
  )

  show heading.where(level: 1): it => {
    pagebreak(weak: true)

    // I contatori di ambienti, figure, tabelle ed equazioni ripartono a ogni capitolo.
    for kind in _env-kinds + _float-kinds {
      counter(figure.where(kind: kind)).update(0)
    }
    counter(math.equation).update(0)

    if it.numbering == none {
      block(width: 100%, above: 0pt, below: 1.5em)[
        #set align(left)
        #set par(justify: false, first-line-indent: 0pt)
        #set text(hyphenate: false)
        #text(size: font-size * 2.25, weight: 700)[#it.body]
      ]
    } else {
      context {
        let n = counter(heading).display("1")
        block(width: 100%, above: 0pt, below: 1.5em)[
          #set align(left)
          #set par(justify: false, first-line-indent: 0pt)
          #set text(hyphenate: false)
          #text(size: font-size * 1.8, weight: 700)[Capitolo #n]
          #v(0.35em)
          #text(size: font-size * 2.25, weight: 700)[#it.body]
        ]
      }
    }
  }

  show heading.where(level: 2): it => {
    block(width: 100%, above: 1.9em, below: 0.85em)[
      #set align(left)
      #set par(justify: false, first-line-indent: 0pt)
      #set text(hyphenate: false)
      #text(size: font-size * 1.35, weight: 700)[
        #context counter(heading).display(it.numbering)
        #h(0.7em)
        #it.body
      ]
    ]
  }

  show heading.where(level: 3): it => {
    block(width: 100%, above: 1.45em, below: 0.65em)[
      #set align(left)
      #set par(justify: false, first-line-indent: 0pt)
      #set text(hyphenate: false)
      #text(size: font-size * 1.14, weight: 700)[
        #context counter(heading).display(it.numbering)
        #h(0.65em)
        #it.body
      ]
    ]
  }

  show heading.where(level: 4): it => {
    block(width: 100%, above: 1.25em, below: 0.55em)[
      #set align(left)
      #set par(justify: false, first-line-indent: 0pt)
      #set text(hyphenate: false)
      #text(size: font-size, weight: 700)[#it.body]
    ]
  }

  // Indice: voci di capitolo in grassetto, sezioni rientrate e spaziatura
  // più ariosa; i puntini di guida restano chiari e leggeri.
  show outline.entry: it => {
    let lvl = it.level
    let dest = it.element.location()
    let title = if it.prefix() == none {
      it.body()
    } else {
      [#it.prefix()#h(0.65em)#it.body()]
    }
    block(
      width: 100%,
      above: if lvl == 1 { 1.2em } else if lvl == 2 { 0.5em } else { 0.10em },
      below: if lvl == 1 { 0.34em } else if lvl == 2 { 0.12em } else { 0.08em },
    )[
      #set par(justify: false, first-line-indent: 0pt, leading: 0.58em)
      #link(dest)[
        #set text(fill: black)
        #it.indented(
          none,
          [
            #if lvl == 1 { strong(title) } else { title }#h(0.45em)#box(width: 1fr, text(fill: luma(135), it.fill))#h(0.4em)#if lvl == 1 { strong(it.page()) } else { it.page() }
          ],
        )
      ]
    ]
  }

  // --------------------------------------------------------------------------
  //  Intestazioni e piè di pagina (stile fancyhdr / book)
  // --------------------------------------------------------------------------
  let running-header = context {
    let p = here().page()
    let current-chapter = none
    let current-section = none
    let chapter-starts-here = false

    for h in query(heading) {
      if h.location().page() > p { break }
      if h.level == 1 {
        current-chapter = h.body
        current-section = none
        if h.location().page() == p { chapter-starts-here = true }
      } else if h.level == 2 {
        current-section = h.body
      }
    }

    // Pagine di apertura capitolo (e pagine senza capitolo): nessuna testata.
    if current-chapter == none or chapter-starts-here {
      none
    } else {
      let side = if twoside and calc.even(here().page()) { "even" } else { "odd" }
      let title = if side == "even" {
        current-chapter
      } else if current-section != none {
        current-section
      } else {
        current-chapter
      }

      let page-number = context {
        set text(style: "normal", weight: 450)
        counter(page).display()
      }
      let running-title = text(style: "italic", fill: luma(45))[#upper(title)]

      set text(size: font-size - 1.5pt)
      let row = if side == "even" {
        grid(
          columns: (auto, 1fr),
          column-gutter: 1.2em,
          align: (left + horizon, right + horizon),
          page-number,
          running-title,
        )
      } else {
        grid(
          columns: (1fr, auto),
          column-gutter: 1.2em,
          align: (left + horizon, right + horizon),
          running-title,
          page-number,
        )
      }
      stack(
        dir: ttb,
        spacing: 0.35em,
        row,
        line(length: 100%, stroke: 0.35pt + luma(130)),
      )
    }
  }

  let page-footer = context {
    let p = here().page()
    let plain = query(heading.where(level: 1)).any(h => h.location().page() == p)
    if plain {
      set text(size: font-size - 0.5pt)
      align(center)[#counter(page).display()]
    } else {
      none
    }
  }

  set page(
    paper: paper,
    margin: if twoside {
      (top: 2.6cm, bottom: 2.6cm, inside: 2.7cm, outside: 2.3cm)
    } else {
      (top: 2.6cm, bottom: 2.6cm, left: 2.6cm, right: 2.6cm)
    },
    columns: 1,
    header: running-header,
    footer: page-footer,
    numbering: none,
  )

  // --------------------------------------------------------------------------
  //  Copertina
  // --------------------------------------------------------------------------
  _cover(title, course, author, date, font-size)

  // Dopo la copertina: si prosegue su pagina dispari (recto) se twoside.
  if twoside {
    pagebreak(to: "odd", weak: true)
  } else {
    pagebreak(weak: true)
  }

  // --------------------------------------------------------------------------
  //  Indice (numerazione romana) e passaggio alla parte principale
  // --------------------------------------------------------------------------
  if toc {
    counter(page).update(1)
    set page(numbering: "i", header: running-header, footer: page-footer)
    outline(title: [Indice], depth: toc-depth, indent: auto)

    // La parte principale inizia su pagina dispari, con numerazione araba.
    if twoside {
      set page(header: none, footer: none, numbering: none)
      pagebreak(to: "odd", weak: true)
    } else {
      pagebreak(weak: true)
    }
  }

  counter(page).update(1)
  set page(numbering: "1", header: running-header, footer: page-footer)

  // --------------------------------------------------------------------------
  //  Contenuto
  // --------------------------------------------------------------------------
  body
}
