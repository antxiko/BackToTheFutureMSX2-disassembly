# Secretos y fallos

## El atajo

Cuando Lorraine te pide que la invites al baile, **di que no**. El juego se salta el ensayo, el coche, a Biff, la guitarra y el beso: **ocho escenas**. Solo te cuesta un punto malo, así que se llega al [final bueno](LOS-FINALES.html) **sin que tus padres se hayan besado**.

## La trampa de la cabina

Desde la cabina se puede llamar a Doc e ir derecho a su casa. Parece un atajo y es al revés: te saltas el accidente de George, no cuenta como salvado, y ya no hay final bueno.

## La llamada perdida se recupera

Si de noche dejas sonar el teléfono, pierdes la cámara y la partida. Pero que ya ha sonado **no se graba**: graba, apaga, vuelve a cargar, y suena otra vez.

## El póster mudo

En el instituto, «ir» no hace nada hasta que miras el póster. **El juego no te da ninguna pista.**

## La carta

Si le das la carta a Doc en la mano, la rompe, y no sirve. Si se la metes en el bolsillo, **también la rompe, pero vale**: en 1985 la saca llena de remiendos.

## El candado

Antes de enseñar el título, el programa mira un sector del disquete que está en un rincón vacío del directorio (`candado`, 0xDC20). Si no encuentra ahí tres números, F5, F6 y F7, **se cuelga sin decir nada**. Quien copiara los ficheros uno a uno se los dejaba atrás.

## Los fallos

- **Cargar funciona de rebote.** La línea que repartía lo leído está convertida en comentario. El arranque va siempre al primer programa, que se lo pasa al segundo, y este al tercero.
- **Sin disquete no avisa.** El programa espera el error 69, y el MSX da el 70. Solo pita. El mensaje de «no hay ningún disquete puesto» **no llega a salir nunca**.
- **Pitidos sin fin** si el fichero de la partida está estropeado.
- **Al cargar en la escena 21** se queda el dibujo del título.
- Unas cuantas erratas en japonés. Y en los comentarios del programa, el título está escrito **«Buck to the future»**.

## Los restos

- Una rutina para leer dibujos en otro formato, que nadie usa.
- Una línea que dice solo «-12360»: lo que quedaría de una orden de borrar mal tecleada.
- **La fecha de los dibujos es de 1996**, y la de los programas, de 1986. *Suposición nuestra:* el reloj del ordenador iba diez años adelantado.

## El volcado que circula tiene una herida

![como sale](../imagenes/pic_34_danado.png)

![como es](../imagenes/pic_34.png)

*Arriba, el dibujo 34 en los disquetes que circulan; debajo, como es.*

Un sector del segundo disquete está mal leído, y ese dibujo sale partido. **El nuestro lo hemos arreglado** con el sector de otro volcado. Es el único dañado. Para arreglar el tuyo hay [una orden](POR-DENTRO.html).

Y el primer disquete tiene dentro la partida de alguien, **grabada el 11 de octubre de 1993**.

## Los otros volcados

- Uno **en un solo disquete** está incompleto: se llenó al copiarlo, y faltan los dibujos desde el 37.
- Uno **en cartucho** es ese mismo, igual de incompleto, metido en una ROM con una herramienta de 2007.
