#import "../template/lib.typ": *

= Dimostrazioni, soluzioni e riquadri <cap:4>

Oltre agli ambienti numerati, il template mette a disposizione `dimostrazione` e `soluzione` per chiudere un enunciato con la sua prova o il suo svolgimento, e `riquadro` per evidenziare un passaggio.

== Dimostrazioni

`dimostrazione` apre un blocco in tondo con l'intestazione «Dimostrazione.» in corsivo e chiude con il quadratino QED. Il parametro facoltativo `nome:` aggiunge una specificazione dopo «Dimostrazione»; il corpo è il contenuto tra parentesi quadre.

#proposizione(nome: [Quadrato di un numero pari], etichetta: "g:pari-quadrato")[
  Se $n$ è pari, allora $n^2$ è pari.
]

#dimostrazione(nome: [della proposizione])[
  Poiché $n$ è pari, esiste $k in ZZ$ con $n = 2k$. Allora
  $ n^2 = (2k)^2 = 4k^2 = 2(2k^2), $
  quindi $n^2$ è pari.
]

#proposizione(nome: [Quadrato di un numero dispari], etichetta: "g:dispari-quadrato")[
  Se $n$ è dispari, allora $n^2$ è dispari.
]

#dimostrazione[
  Se $n = 2k + 1$, allora $n^2 = 4k^2 + 4k + 1 = 2(2k^2 + 2k) + 1$ è dispari.
]

```typ
#dimostrazione[
  Testo della dimostrazione senza nome.
]

#dimostrazione(nome: [della proposizione])[
  Testo della dimostrazione con nome.
]
```

Il blocco è spezzabile tra più pagine e può contenere più paragrafi, formule in blocco, elenchi e figure. Il quadratino QED viene allineato a destra dell'ultima riga.

== Soluzioni

`soluzione` è l'analogo di `dimostrazione` per gli esercizi: intestazione «Soluzione.» in corsivo, corpo in tondo e QED finale. Anche qui `nome:` è facoltativo.

#esercizio(etichetta: "g:esercizio-arithmetica")[
  Calcolare $2 + 3 times 4$.
]

#soluzione[
  Per la precedenza della moltiplicazione,
  $ 2 + 3 times 4 = 2 + 12 = 14. $
]

```typ
#soluzione[
  Svolgimento dell'esercizio.
]

#soluzione(nome: [dell'esercizio 4.1])[
  Svolgimento con specificazione.
]
```

== Riquadri evidenziati

`riquadro` crea un blocco con barra colorata a sinistra, sfondo chiaro e angoli leggermente arrotondati. Il titolo è facoltativo; `colore:` cambia il colore della barra, del titolo e dello sfondo. Il colore predefinito è il blu d'accento del template (`rgb("#23395d")`).

#riquadro(titolo: [Da ricordare])[
  Un riquadro con il colore predefinito: utile per proprietà, formule chiave o avvertenze generali.
]

#riquadro(titolo: [Attenzione], colore: rgb("#9a3412"))[
  Un riquadro con colore personalizzato: la barra e il titolo diventano arancioni, lo sfondo è la versione molto chiara dello stesso colore.
]

```typ
#riquadro(titolo: [Da ricordare])[
  Testo del riquadro con il colore predefinito.
]

#riquadro(titolo: [Attenzione], colore: rgb("#9a3412"))[
  Testo del riquadro con un colore personalizzato.
]
```

== Riepilogo dei comandi di questo capitolo

#tabella(
  colonne: (auto, auto, 1fr),
  intestazioni: ([Comando], [Parametri], [Uso]),
  righe: (
    ([`dimostrazione`], [`nome: none`, corpo], [Dimostrazione in tondo, QED finale.]),
    ([`soluzione`], [`nome: none`, corpo], [Svolgimento in tondo, QED finale.]),
    ([`riquadro`], [`titolo: none`, `colore: accent`, corpo], [Blocco evidenziato.]),
  ),
  didascalia: [Comandi descritti in questo capitolo.],
  allineamento: (left + horizon, left + horizon, left + horizon),
)
