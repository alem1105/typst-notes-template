// ============================================================================
//  Guida agli elementi del template — file principale
// ----------------------------------------------------------------------------
//  Compila dalla radice del repository con:
//     typst compile --root . guida.typ guida.pdf
// ============================================================================

#import "template/lib.typ": *

#show: book.with(
  title: "Guida agli elementi del template",
  course: "Typst in stile LaTeX book",
  author: "Documentazione",
  date: "Versione 1.0",
  toc-depth: 2,
)

#include "guida/00-introduzione.typ"
#include "guida/01-struttura.typ"
#include "guida/02-paragrafi.typ"
#include "guida/03-ambienti.typ"
#include "guida/04-dimostrazioni.typ"
#include "guida/05-figure-tabelle.typ"
#include "guida/06-equazioni.typ"
#include "guida/07-personalizzazione.typ"
#include "guida/08-riepilogo.typ"
