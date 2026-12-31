#import "../template/lib.typ": *

= Paragraphs and run-in headings <cap:2>

The template sets body text justified on both sides, with generous line spacing and a first-line indent of `1.5em`. By convention, the first paragraph after a chapter or section heading is not indented; subsequent paragraphs, and those inside environments, have the first-line indent.

== Paragraph with a run-in title

#paragraph[Run-in title][
  The `paragraph` command produces a paragraph with a bold title on the same line as the text, like LaTeX's `\paragraph`. The body can contain several paragraphs: the second one will have the first-line indent.

  This is the second paragraph of the same `paragraph`: it starts indented and stays inside the block.
]

```typ
#paragraph[Run-in title][
  Paragraph text. If the body contains an empty line,
  the following paragraph will have the indent.
]
```

The title is required; the body in square brackets can contain text, formulas, lists and other elements. Paragraph spacing and indentation are configured in `book(...)`, in the library `template/lib.typ`, as described in #link(<cap:7>)[chapter 7].
