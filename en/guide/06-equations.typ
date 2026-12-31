#import "../template/lib.typ": *

= Equations <cap:6>

The template automatically numbers display equations per chapter, as `(6.1)`, `(6.2)`, ... and sets the math font. The only command added for equations is `unnumbered-equation`, which displays a block formula without a number.

== Numbered and unnumbered equations

A display equation written directly in the text receives a number on the right and can be labelled with `<label-name>`:

$ lim_(x -> 0) (sin x)/x = 1. $ <g:eq-sine>

As @g:eq-sine shows, the standard sine limit underlies many trigonometric formulas. For a block formula *without a number*, use `unnumbered-equation($ ... $)`:

#unnumbered-equation($ (a + b)^2 = a^2 + 2a b + b^2. $)

```typ
// Numbered display equation, with a label
$ lim_(x -> 0) (sin x)/x = 1. $ <eq:sine>

// Reference: @eq:sine -> "Equation (6.1)"

// Unnumbered display equation
#unnumbered-equation($ a^2 + b^2 = c^2. $)
```

== References and numbering

Display equations automatically receive a per-chapter number; to suppress numbering, use `unnumbered-equation(...)`. To label a numbered formula, add `<label-name>` immediately after the closing of the block, as in `$ ... $ <eq:sine>`; refer to it later with `@eq:sine`.

The number shown by a reference is that of the formula in the chapter where it appears, even if the reference is in another chapter. Equation labels use the prefix `eq:` by convention.
