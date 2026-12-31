#import "../template/lib.typ": *

= Figures, tables and images <cap:5>

Figures and tables are numbered per chapter (`Figure 5.1`, `Table 5.2`, ...) exactly like environments. Both are referenceable with `@label`; figures have the caption below, tables above.

== Figures

`figure` wraps content (typically `image(...)`) in a figure with a caption and, optionally, a label. The image is saved in the `assets/` folder at the project root and referenced by an absolute path from the project root, for example `/assets/parabola.svg`.

#figure(
  image("/assets/parabola.svg", width: 62%),
  caption: [The parabola $f(x) = x^2/2$ and its tangent line at $x_0 = 1$.],
  label: "g:figure",
)

@g:figure shows the geometric meaning of the derivative: the tangent line at $x_0 = 1$ has equation $y = f(x_0) + f'(x_0)(x - x_0)$.

```typ
#figure(
  image("/assets/parabola.svg", width: 62%),
  caption: [The parabola and its tangent line.],
  label: "fig:parabola",
)

// With explicit placement:
#figure(
  image("/assets/parabola.svg", width: 50%),
  caption: [Caption.],
  label: "fig:parabola-top",
  position: top,        // top, bottom or none (leave it to Typst)
)
```

`position:` accepts `none` (the default; Typst decides), `top` or `bottom`. To resize the image use `width:` (a percentage or length) and, if needed, `height:`; for example `image("/assets/figure.png", width: 70%)`.

== Tables

`table` builds a table in `booktabs` style: a thick top rule, a thin rule below the headers, a thick bottom rule and no vertical lines. Its parameters are `columns`, `headers`, `rows`, `caption`, `label`, `position` and `alignment`.

#table(
  columns: (auto, auto, 1fr),
  headers: ([Symbol], [Name], [Example]),
  rows: (
    ([$in$], [belongs to], [$x in A$]),
    ([$subset.eq$], [contained in or equal to], [$A subset.eq B$]),
    ([$=>$], [implies], [$P => Q$]),
    ([$<=>$], [equivalent], [$P <=> Q$]),
  ),
  caption: [Some symbols used in the notes and an example for each.],
  label: "g:table",
  alignment: (center + top, left + top, left + top),
)

@g:table summarises four recurring symbols. `columns:` can be a number or an array of widths; if omitted, the number of columns is inferred from the first row (or from the headers).

The default alignment is `left + top`: cells aligned to the left and at the top. `alignment:` accepts every form supported by Typst:

- a single alignment, for example `alignment: center + top`;
- an array with one alignment per column, for example `(center + top, left + top, right + top)`;
- a function `(x, y) => ...` based on column and row, for example to centre only the header row (`y == 0`).

```typ
#table(
  columns: (auto, auto, 1fr),              // or: columns: 3
  headers: ([Column 1], [Column 2], [Column 3]),
  rows: (
    ([Cell 1], [Cell 2], [Cell 3]),
    ([Cell 4], [Cell 5], [Cell 6]),
  ),
  caption: [Description of the table.],
  label: "tab:example",
  position: none,                          // top, bottom or none
  alignment: (left + top, center + top, left + top),
)

// Centred headers, first column right-aligned, text left-aligned:
#table(
  columns: (auto, auto, 1fr),
  headers: ([A], [B], [Description]),
  rows: (([1], [2], [Text]),),
  alignment: (x, y) => if y == 0 { center + top } else if x == 0 { right + top } else { left + top },
)

// Table without headers:
#table(
  columns: (auto, 1fr),
  rows: (
    ([Item], [Description]),
    ([Another item], [Another description]),
  ),
  caption: [Table without a header row.],
)
```

For a table with `headers: ()` (an empty array) no header row is drawn and the inner thin rule does not appear.

== References to figures and tables

References are written with `@` as for environments: `@g:figure`, `@g:table`. The chapter number in a reference is taken from the figure or table's position, so it stays correct even if the reference is in an earlier or later chapter.
