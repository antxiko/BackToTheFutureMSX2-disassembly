# Por dentro

## Rehacer los disquetes

Los disquetes no se distribuyen. Con los tuyos en la raíz como `bttf_1.dsk` (sha1 `b5c0612860f6f0f3bcf3d515384c6f45c4d35e3a`) y `bttf_2.dsk` (sha1 `4ac31fa584e18754941fb6369e7e1acd24085c4c`):

    make comprueba    # el sha256 de los dos volcados
    make              # los listados, los dos disquetes montados byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y las ROM de un MSX2 japonés)
    make web          # las páginas, con Jekyll

El segundo disquete que circula (sha1 `cae6007bbcd20ccd98221045776c844768407b83`) trae [un sector mal leído](SECRETOS-Y-FALLOS.html). Si el tuyo es ese, arréglalo antes:

    python3 tools/arregla.py bttf_2.dsk

## Las cifras del código máquina

| | |
|---|---|
| bytes | 334 |
| de ellos, código | 296 |
| y datos, con nombre | 38 |
| bytes sin identificar | 0 |
| instrucciones | 169 |
| instrucciones comentadas | 88 (52,1 %) |
| rutinas y etiquetas | 11 |

Hace dos cosas: pintar los dibujos y mirar el candado. Todo lo demás es BASIC.

## Las comprobaciones

- Un programa nuestro recorre **todas las partidas posibles**: 312.799 situaciones.
- **91 partidas jugadas con teclas** pasan por las 526 respuestas distintas que da el juego.
- En ellas, **7.771 pantallas** pintadas desde los disquetes: 0 puntos distintos.
- Grabar y volver a cargar, en las 23 escenas que dejan hacerlo.

El disquete no lo emulamos entero: los segundos que tarda en salir un dibujo, unos 2,7, son aproximados.

## La memoria

| Dirección | Qué hay |
|---|---|
| 0xDB00 | la rutina que pinta los dibujos |
| 0xDC11 | catorce números de la partida, para pasarlos de un programa a otro |
| 0xDC1F | las doce cosas del equipaje |
| 0xDC20 | el candado. Una vez abierto, el equipaje se escribe encima |
