#import "../template/lib.typ": *

#unnumbered-chapter[How to use this guide]

This guide collects only the elements provided by `template/lib.typ`: the `book(...)` function for setting the cover, contents and page layout; the numbered and referenceable environments; proofs, solutions, figures, tables, callouts, paragraphs and equations. Features already included in Typst are not described here.

Every element is shown *in use* in the PDF and accompanied by a code block with the exact syntax to copy.

#paragraph[Conventions][
  Parameters described as optional may be omitted. For numbered environments, `name:` adds a title in parentheses after the number, while `label:` allows the environment to be referenced in the text with `@label-name`. By convention we use the prefixes `thm:`, `prop:`, `lem:`, `cor:`, `def:`, `ex:`, `rem:`, `exer:`, `fig:`, `tab:` and `eq:`.
]

#paragraph[An example of a reference][
  References point to the actual element, not to the place where they are written. For example, @g:eq-sine appears later, in #link(<cap:6>)[chapter 6], yet here it is already shown with its correct number. The same holds for @g:figure and for @g:table.
]

#callout(title: [This guide is itself a template document])[
  The cover, contents, headers, environments, paragraphs, callouts, figures, tables and equations of this guide are produced by the same `template/lib.typ`. You can open `guide.typ` and the files in `guide/` as a further complete example.
]

#paragraph[Structure of the guide][
  #link(<cap:1>)[Chapter 1] describes `book(...)`, the cover, contents and document structure; #link(<cap:2>)[chapter 2] covers `paragraph`; #link(<cap:3>)[chapters 3]–#link(<cap:4>)[4] cover numbered environments, proofs, solutions and callouts. #link(<cap:5>)[Chapter 5] covers figures and tables, #link(<cap:6>)[chapter 6] equations and #link(<cap:7>)[chapter 7] customising the library. #link(<cap:8>)[Chapter 8] is a tabular summary of all template commands.
]
