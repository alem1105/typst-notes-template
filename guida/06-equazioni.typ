#import "../template/lib.typ": *

= Equazioni <cap:6>

Il template numera automaticamente le equazioni in blocco per capitolo, come `(6.1)`, `(6.2)`, ... e imposta il font matematico. L'unico comando aggiunto per le equazioni è `equazione-senza-numero`, che mostra una formula in blocco senza numero.

== Equazioni numerate e senza numero

Un'equazione in blocco scritta direttamente nel testo riceve un numero a destra ed è etichettabile con `<nome-etichetta>`:

$ lim_(x -> 0) (sin x)/x = 1. $ <g:eq-seno>

Come mostra @g:eq-seno, il limite notevole del seno è alla base di molte formule trigonometriche. Per una formula in blocco *senza numero* si usa `equazione-senza-numero($ ... $)`:

#equazione-senza-numero($ (a + b)^2 = a^2 + 2a b + b^2. $)

```typ
// Equazione in blocco numerata, con etichetta
$ lim_(x -> 0) (sin x)/x = 1. $ <eq:seno>

// Riferimento: @eq:seno -> «Equazione (6.1)»

// Equazione in blocco senza numero
#equazione-senza-numero($ a^2 + b^2 = c^2. $)
```

== Riferimenti e numerazione

Le equazioni in blocco ricevono automaticamente un numero per capitolo; per evitarne la numerazione si usa `equazione-senza-numero(...)`. Per etichettare una formula numerata si aggiunge `<nome-etichetta>` subito dopo la chiusura del blocco, come in `$ ... $ <eq:seno>`; si richiama poi con `@eq:seno`.

Il numero mostrato da un riferimento è quello della formula nel capitolo in cui essa si trova, anche se il riferimento è in un altro capitolo. Le etichette delle equazioni usano per convenzione il prefisso `eq:`.
