#import "../template/lib.typ": *

= Document structure, cover and contents <cap:1>

Every template document begins with `#import "template/lib.typ": *` and the show rule `#show: book.with(...)`, which applies the `book` settings to the whole document. After `book.with(...)` you either write chapters with headings or include files from the `chapters/` folder.

== Cover metadata

The cover shows only the course, title and author. The date is optional and appears below the author only if you set it.

```typ
#import "template/lib.typ": *

#show: book.with(
  title: "Lecture Notes in Mathematical Analysis I",
  course: "Bachelor's Degree in Mathematics",
  author: "Name Surname",
  // Optional:
  // date: "Academic year 2026/2027",
)

#include "chapters/01-sets-functions.typ"
```

All parameters of `book(...)` are summarised in the following table.

#table(
  columns: (auto, auto, 1fr),
  headers: ([Parameter], [Default], [Meaning]),
  rows: (
    ([`title`], [`none`], [Title on the cover and in PDF metadata.]),
    ([`course`], [`none`], [Course, in tracked uppercase on the cover.]),
    ([`author`], [`none`], [Author's name and surname.]),
    ([`date`], [`none`], [Optional line below the author.]),
    ([`toc`], [`true`], [Show or hide the contents.]),
    ([`toc-depth`], [`3`], [Maximum contents levels: 1, 2 or 3.]),
    ([`twoside`], [`true`], [Two-sided layout with blank filler pages.]),
    ([`paper`], [`"a4"`], [Page size.]),
    ([`font-size`], [`10.5pt`], [Body text size.]),
  ),
  caption: [Parameters of the `book(...)` function.],
  label: "g:tab-book",
  alignment: (left + horizon, left + horizon, left + horizon),
)

With `twoside: true`, the cover and contents sit on odd pages and chapters start on odd pages, automatically inserting a blank page when needed. The contents use Roman numerals (`i`, `ii`, ...); the main text restarts at `1`. Chapter-opening pages have a centred page number at the bottom and no header; other pages have an outer page number and the running header. With `twoside: false` the margins are symmetric and no blank pages are inserted.

== Chapters, sections and subsections

Headings use Typst's standard levels: `=` for a chapter, `==` for a section and `===` for a subsection. The `book(...)` function sets their appearance, numbering and entries in the contents according to `toc-depth`. At the start of each chapter the counters for environments, equations, figures and tables reset to zero: the first theorem of #link(<cap:2>)[chapter 2] will be `Theorem 2.1`, the first equation `(2.1)`, and so on.

== Unnumbered chapters

For a chapter that must not be numbered, such as a preface or a conclusion, use `unnumbered-chapter`. It appears in the contents without a number; the counters stay where they are until a numbered chapter begins.

```typ
#unnumbered-chapter[Preface]

Text of the unnumbered chapter.
```

This guide itself opens with an unnumbered chapter, “How to use this guide”; in the contents it has no number and its page appears as `1`.

== Contents, pages and numbering

The contents are generated automatically by `book(...)` with `outline(...)`. First-level entries are bold and slightly more spaced. To hide the contents set `toc: false`; to limit it to chapters and sections use `toc-depth: 2`. The default depth is `3`.

```typ
#show: book.with(
  title: "Lecture Notes",
  course: "Course",
  author: "Name Surname",
  toc: false,       // no contents
  // toc-depth: 2,  // or contents limited to chapters and sections
)
```

Running headers show the section name on odd pages and the chapter name on even pages (or the chapter name when there is no section yet); chapter-opening pages have no header. All of these settings are controlled by `book(...)` in the library `template/lib.typ`.
