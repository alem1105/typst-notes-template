#import "../template/lib.typ": *

= Customising the template <cap:7>

Global behaviour for the English version lives in `english/template/lib.typ`; for the Italian version it lives in `template/lib.typ`. This library contains only the template's settings and commands.

== Text and paragraphs

Text spacing is configured in `book`:

```typ
set par(
  justify: true,
  leading: 0.65em,        // line spacing
  spacing: 0.75em,        // paragraph spacing
  first-line-indent: (amount: 1.5em, all: false),
)
```

== Lists and term lists

The style of bulleted lists, numbered lists and term lists is defined in `book` with `set list`, `set enum` and `show terms`. Markers use the accent colour; indentation, spacing and number alignment are changed in the same rules. In term lists the term is bold and followed by a colon, and the description is indented in a dedicated column.

== Accent colour

The default accent colour is `rgb("#23395d")`. You can change the `accent` variable at the top of the library; the colour is used for headings, links, citations and callout bars.

== Environments and callouts

Environment and callout spacing is controlled by `above:` and `below:` in the blocks of `_render-env`, `proof`, `solution`, `paragraph` and `callout` (in Italian `dimostrazione`, `soluzione`, `paragrafo` and `riquadro`).

== Adding a chapter

To add a chapter to the English notes:

```typ
// Create english/chapters/05-new-chapter.typ with:
#import "../template/lib.typ": *

= New chapter title
Text...

// In english/main.typ add, at the end:
#include "chapters/05-new-chapter.typ"
```

For the Italian version the procedure is the same in `chapters/` and `main.typ`.
