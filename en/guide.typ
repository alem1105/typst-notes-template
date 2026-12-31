// ============================================================================
//  Guide to the template elements — English main file
// ----------------------------------------------------------------------------
//  From the repository root compile with:
//     typst compile --root . english/guide.typ english/guide.pdf
// ============================================================================

#import "template/lib.typ": *

#show: book.with(
  title: "Guide to the Template Elements",
  course: "Typst in LaTeX book style",
  author: "Documentation",
  date: "Version 1.0 (English)",
  toc-depth: 2,
)

#include "guide/00-introduction.typ"
#include "guide/01-structure.typ"
#include "guide/02-paragraphs.typ"
#include "guide/03-environments.typ"
#include "guide/04-proofs.typ"
#include "guide/05-figures-tables.typ"
#include "guide/06-equations.typ"
#include "guide/07-customisation.typ"
#include "guide/08-summary.typ"
