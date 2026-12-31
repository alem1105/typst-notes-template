#import "../template/lib.typ": *

= Numbered environments and references <cap:3>

The template offers eight numbered environments: `theorem`, `proposition`, `lemma`, `corollary`, `definition`, `example`, `remark` and `exercise`. They are all numbered per chapter (`Theorem 3.1`, `Definition 3.2`, ...), reset to zero at the start of each chapter and can be labelled so they are referenced with `@label`.

The syntax is uniform:

```typ
#theorem(name: [Optional title], label: "thm:example")[
  Theorem body.
]

#definition(label: "def:example")[
  Definition body, without a title.
]
```

Both `name:` and `label:` are optional; the body is the content in square brackets. If `name:` is present it appears in parentheses after the number; if `label:` is present the environment can be referenced with `@label`. Theorems, propositions, lemmas and corollaries have italic bodies; definitions, examples and exercises are roman; remarks have a run-in title.

== All environments in use

#theorem(name: [Pythagorean theorem], label: "g:theorem")[
  In a right triangle with legs $a$ and $b$ and hypotenuse $c$,
  $ a^2 + b^2 = c^2. $
]

#proposition(name: [Sum of even and odd], label: "g:proposition")[
  The sum of an even number and an odd number is odd.
]

#lemma(name: [Transitivity of order], label: "g:lemma")[
  If $a <= b$ and $b <= c$, then $a <= c$.
]

#corollary(name: [Immediate consequence], label: "g:corollary")[
  If $a <= b$, then $a + c <= b + c$ for every $c in RR$.
]

#definition(name: [Even number], label: "g:definition")[
  An integer $n$ is *even* if there exists $k in ZZ$ such that $n = 2k$.
]

#example(name: [An even number], label: "g:example")[
  Since $14 = 2 times 7$, the number $14$ is even.
]

#remark(label: "g:remark")[
  The body of remarks begins on the same line as the title. The `name:` parameter is optional here too.
]

#exercise(name: [Quick check], label: "g:exercise")[
  Prove that the sum of two even numbers is even.
]

== Syntax of individual environments

```typ
#theorem(name: [...], label: "g:theorem")[ ... ]
#proposition(name: [...], label: "g:proposition")[ ... ]
#lemma(name: [...], label: "g:lemma")[ ... ]
#corollary(name: [...], label: "g:corollary")[ ... ]
#definition(name: [...], label: "g:definition")[ ... ]
#example(name: [...], label: "g:example")[ ... ]
#remark[ ... ]
#exercise(name: [...], label: "g:exercise")[ ... ]
```

#table(
  columns: (auto, auto, auto),
  headers: ([Environment], [Body], [Title]),
  rows: (
    ([`theorem`, `proposition`, `lemma`, `corollary`], [italic], [separate, below the title]),
    ([`definition`, `example`, `exercise`], [roman], [separate, below the title]),
    ([`remark`], [roman], [run-in, on the same line]),
  ),
  caption: [Body style and title position in the different environments.],
  alignment: (left + horizon, left + horizon, left + horizon),
)

== References with `@`

To cite an environment in the text, use its name with `@`. For example, @g:theorem states that $a^2 + b^2 = c^2$; @g:definition clarifies what “even” means; @g:lemma is an elementary property of order; @g:corollary is a consequence of it; @g:example shows a concrete case; @g:exercise proposes a check. @g:proposition and @g:remark are also clickable links in the PDF.

```typ
As @g:theorem states, and as @g:definition recalls, ...

See also @g:exercise.
```

References to numbered environments are computed from the target environment's location: they therefore work even when the environment is in another chapter or on a page after the reference. Labels can be any string without spaces; to avoid collisions it is advisable to use the prefixes `thm:`, `prop:`, `lem:`, `cor:`, `def:`, `ex:`, `rem:` and `exer:`.
