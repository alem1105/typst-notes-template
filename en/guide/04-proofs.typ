#import "../template/lib.typ": *

= Proofs, solutions and callouts <cap:4>

Besides numbered environments, the template provides `proof` and `solution` to close a statement with its proof or working, and `callout` to highlight a passage.

== Proofs

`proof` opens an upright block with the italic heading “Proof.” and closes with the QED square. The optional `name:` parameter adds a specification after “Proof”; the body is the content in square brackets.

#proposition(name: [Square of an even number], label: "g:even-square")[
  If $n$ is even, then $n^2$ is even.
]

#proof(name: [of the proposition])[
  Since $n$ is even, there exists $k in ZZ$ with $n = 2k$. Then
  $ n^2 = (2k)^2 = 4k^2 = 2(2k^2), $
  so $n^2$ is even.
]

#proposition(name: [Square of an odd number], label: "g:odd-square")[
  If $n$ is odd, then $n^2$ is odd.
]

#proof[
  If $n = 2k + 1$, then $n^2 = 4k^2 + 4k + 1 = 2(2k^2 + 2k) + 1$ is odd.
]

```typ
#proof[
  Proof text without a name.
]

#proof(name: [of the proposition])[
  Proof text with a name.
]
```

The block can break across pages and may contain several paragraphs, display formulas, lists and figures. The QED square is aligned to the right at the end of the last line.

== Solutions

`solution` is the counterpart of `proof` for exercises: italic heading “Solution.”, upright body and a final QED. Here too `name:` is optional.

#exercise(label: "g:exercise-arithmetic")[
  Compute $2 + 3 times 4$.
]

#solution[
  By the precedence of multiplication,
  $ 2 + 3 times 4 = 2 + 12 = 14. $
]

```typ
#solution[
  Working of the exercise.
]

#solution(name: [of exercise 4.1])[
  Working with a specification.
]
```

== Highlighted callouts

`callout` creates a block with a coloured bar on the left, a light background and slightly rounded corners. The title is optional; `color:` changes the colour of the bar, title and background. The default colour is the template's accent blue (`rgb("#23395d")`).

#callout(title: [Remember])[
  A callout with the default colour: useful for properties, key formulas or general warnings.
]

#callout(title: [Warning], color: rgb("#9a3412"))[
  A callout with a custom colour: the bar and title become orange, and the background is a very light shade of the same colour.
]

```typ
#callout(title: [Remember])[
  Callout text with the default colour.
]

#callout(title: [Warning], color: rgb("#9a3412"))[
  Callout text with a custom colour.
]
```

== Summary of commands in this chapter

#table(
  columns: (auto, auto, 1fr),
  headers: ([Command], [Parameters], [Use]),
  rows: (
    ([`proof`], [`name: none`, body], [Upright proof block, final QED.]),
    ([`solution`], [`name: none`, body], [Upright solution block, final QED.]),
    ([`callout`], [`title: none`, `color: accent`, body], [Highlighted block.]),
  ),
  caption: [Commands described in this chapter.],
  alignment: (left + horizon, left + horizon, left + horizon),
)
