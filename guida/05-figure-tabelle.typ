#import "../template/lib.typ": *

= Figure, tabelle e immagini <cap:5>

Figure e tabelle si numerano per capitolo (`Figura 5.1`, `Tabella 5.2`, ...) esattamente come gli ambienti. Entrambe sono riferibili con `@etichetta`; le figure hanno la didascalia sotto, le tabelle sopra.

== Figure

`figura` incapsula un contenuto (tipicamente `image(...)`) in una figura con didascalia e, facoltativamente, etichetta. L'immagine va salvata nella cartella `assets/` e richiamata con un percorso assoluto dal root del progetto, per esempio `/assets/parabola.svg`.

#figura(
  image("/assets/parabola.svg", width: 62%),
  didascalia: [La parabola $f(x) = x^2/2$ e la retta tangente nel punto $x_0 = 1$.],
  etichetta: "g:figura",
)

La @g:figura mostra il significato geometrico della derivata: la retta tangente in $x_0 = 1$ ha equazione $y = f(x_0) + f'(x_0)(x - x_0)$.

```typ
#figura(
  image("/assets/parabola.svg", width: 62%),
  didascalia: [La parabola e la sua retta tangente.],
  etichetta: "fig:parabola",
)

// Con posizionamento esplicito:
#figura(
  image("/assets/parabola.svg", width: 50%),
  didascalia: [Didascalia.],
  etichetta: "fig:parabola-top",
  posizione: top,       // top, bottom o none (lasciare a Typst)
)
```

`posizione:` accetta `none` (predefinito, decide Typst), `top` o `bottom`. Per ridimensionare l'immagine si usa `width:` (percentuale o lunghezza) e, se serve, `height:`; per esempio `image("/assets/figura.png", width: 70%)`.

== Tabelle

`tabella` costruisce una tabella in stile `booktabs`: linea spessa in alto, linea sottile sotto le intestazioni, linea spessa in basso, nessuna linea verticale. I parametri sono `colonne`, `intestazioni`, `righe`, `didascalia`, `etichetta`, `posizione` e `allineamento`.

#tabella(
  colonne: (auto, auto, 1fr),
  intestazioni: ([Simbolo], [Nome], [Esempio]),
  righe: (
    ([$in$], [appartiene], [$x in A$]),
    ([$subset.eq$], [contenuto o uguale], [$A subset.eq B$]),
    ([$=>$], [implica], [$P => Q$]),
    ([$<=>$], [equivalente], [$P <=> Q$]),
  ),
  didascalia: [Alcuni simboli usati negli appunti e un esempio per ciascuno.],
  etichetta: "g:tabella",
  allineamento: (center + top, left + top, left + top),
)

La @g:tabella riassume quattro simboli ricorrenti. `colonne:` può essere un numero o un array di larghezze; se si omette, il numero di colonne viene dedotto dalla prima riga (o dalle intestazioni).

L'allineamento predefinito è `left + top`: celle allineate a sinistra e in alto. `allineamento:` accetta tutte le forme previste da Typst:

- un singolo allineamento, per esempio `allineamento: center + top`;
- un array con un allineamento per colonna, per esempio `(center + top, left + top, right + top)`;
- una funzione `(x, y) => ...` in base a colonna e riga, per esempio per centrare solo la riga di intestazione (`y == 0`).

```typ
#tabella(
  colonne: (auto, auto, 1fr),              // oppure: colonne: 3
  intestazioni: ([Colonna 1], [Colonna 2], [Colonna 3]),
  righe: (
    ([Cella 1], [Cella 2], [Cella 3]),
    ([Cella 4], [Cella 5], [Cella 6]),
  ),
  didascalia: [Descrizione della tabella.],
  etichetta: "tab:esempio",
  posizione: none,                         // top, bottom o none
  allineamento: (left + top, center + top, left + top),
)

// Intestazioni centrate, prima colonna a destra, testo a sinistra:
#tabella(
  colonne: (auto, auto, 1fr),
  intestazioni: ([A], [B], [Descrizione]),
  righe: (([1], [2], [Testo]),),
  allineamento: (x, y) => if y == 0 { center + top } else if x == 0 { right + top } else { left + top },
)

// Tabella senza intestazioni:
#tabella(
  colonne: (auto, 1fr),
  righe: (
    ([Voce], [Descrizione]),
    ([Altra voce], [Altra descrizione]),
  ),
  didascalia: [Tabella senza riga di intestazione.],
)
```

Per una tabella con `intestazioni: ()` (array vuoto) la riga di intestazione non viene disegnata e la linea sottile interna non compare.

== Riferimenti a figure e tabelle

I riferimenti si scrivono con `@` come per gli ambienti: `@g:figura`, `@g:tabella`. Il numero del capitolo nel riferimento viene preso dalla posizione della figura o della tabella, quindi resta corretto anche se il riferimento si trova in un capitolo precedente o successivo.
