#import "../template/lib.typ": *

= Quick summary of template commands <cap:8>

The following table summarises all commands defined in `template/lib.typ`.

== Template commands

#table(
  columns: (auto, 1.15fr, 1.3fr),
  headers: ([Command], [Parameters], [Use]),
  rows: (
    ([`book(...)`], [`title, course, author, date, toc, toc-depth, twoside, paper, font-size`], [Sets the cover, contents, numbering and layout.]),
    ([`theorem`, `proposition`, `lemma`, `corollary`], [`name: none, label: none, body`], [Per-chapter numbered environment, italic body.]),
    ([`definition`, `example`, `exercise`], [`name: none, label: none, body`], [Per-chapter numbered environment, upright body.]),
    ([`remark`], [`name: none, label: none, body`], [Numbered environment with run-in title and upright body.]),
    ([`proof`], [`name: none, body`], [Proof block with italic heading and QED.]),
    ([`solution`], [`name: none, body`], [Solution block with italic heading and QED.]),
    ([`figure`], [`content, caption, label, position`], [Figure with caption below and per-chapter number.]),
    ([`table`], [`columns, headers, rows, caption, label, position, alignment`], [`booktabs`-style table, caption above and per-chapter number.]),
    ([`paragraph`], [`title, body`], [Paragraph with bold run-in title.]),
    ([`callout`], [`title: none, color: accent, body`], [Highlighted block with coloured bar.]),
    ([`unnumbered-equation`], [`body`], [Centred, unnumbered display formula.]),
    ([`unnumbered-chapter`], [`title`], [Unnumbered chapter, shown in the contents without a number.]),
  ),
  caption: [Commands defined in `template/lib.typ`.],
  alignment: (left + horizon, left + horizon, left + horizon),
)

== Common mistakes to avoid

#callout(title: [Check], color: rgb("#9a3412"))[
  - Every call to a template macro needs the hash: `#theorem[...]`, not `theorem[...]`.
  - Labels contain no spaces: `"thm:uniqueness"`, not `"thm: uniqueness"`.
  - An `@eq:name` label must be defined with `<eq:name>` after a display formula; a figure or table with `label:` is immediately referenceable.
  - Images are saved in `assets/` and referenced with `/assets/file-name`, compiling with `--root .` or with the project scripts.
]

== Checklist for starting a new document

1. Edit title, course and author in `main.typ`, in the call to `book(...)`.
2. Create chapter files in `chapters/` (or `english/chapters/` for the English version), each with `#import "../template/lib.typ": *` and a first-level heading `= ...`.
3. Add the `#include "chapters/..."` lines to `main.typ` (or `english/main.typ`), in the desired order.
4. Use the template elements described in this guide; for compilation commands see the project's `README.md`.
