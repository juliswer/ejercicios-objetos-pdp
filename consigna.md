# Parcial de práctica: Los Domadores

**Paradigma de Objetos**

Todo domador recuerda el día en que eligió su primer huevo en el Refugio del Valle: un Draco, un Pyra o un Aqua. Nos pidieron modelar el mundo de los dragones con el paradigma de objetos.

*Aclaración: no hace falta escribir getters ni setters. Alcanza con declarar los atributos e indicar cuáles tienen accessors.*

---

## Punto 1: ¡Está creciendo! (3 puntos)

De cada dragón conocemos su apodo y su nivel (de 1 a 60). Hay dragones de distintas especies, y en este parcial trabajamos solo con las de la tabla:

| Especie | Evoluciona a | Nivel de evolución |
| --- | --- | --- |
| Draco | Draconis | 12 |
| Draconis | Draconius | 30 |
| Draconius | — | — |
| Pyra | Pyrax | 15 |
| Pyrax | Pyrion | 35 |
| Pyrion | — | — |
| Aqua | Aquor | 14 |
| Aquor | Aquaris | 32 |
| Aquaris | — | — |

Cuando un dragón sube de nivel y alcanza el nivel de evolución de su especie, evoluciona. Las especies sin evolución simplemente suben de nivel. Al evolucionar, el dragón **sigue siendo el mismo**: conserva su apodo y su nivel, pero pasa a ser de la nueva especie.

**Elegí tu huevo:** de la tabla, elegí una sola familia y modelá solamente esas tres especies. Después creá a tu dragón inicial, de nivel 4, con el apodo que quieras. Te acompaña en el resto del parcial.

Se pide:

- Modelar las especies de la familia elegida y crear tu dragón inicial.
- Que un dragón pueda **subir de nivel**, teniendo en cuenta las reglas del negocio. En caso de no cumplir alguna, defina de qué manera debe responder.

---

## Punto 2: ¡Amuleto, ahora! (2 puntos)

Los domadores adoptan dragones salvajes, es decir, los que no tienen domador. Cada domador lleva un cofre con amuletos y tiene un establo de hasta 5 dragones. Vos también sos domador: tu establo empieza con tu dragón inicial y tu cofre, con algunos amuletos.

Todo amuleto doma a un dragón si es salvaje, y además:

- **Lazo:** cada uno tiene su propio alcance, y el nivel del dragón no puede superarlo.
- **Red:** también tiene su propio alcance, pero el dragón puede tener hasta 5 niveles más que ese alcance.
- **Silbato de plata:** solo funciona con dragones que ya evolucionaron al menos una vez (es decir, que no están en la primera etapa de su familia).
- **Cuerno ancestral:** no pide nada más.

Los amuletos se gastan al usarse, **excepto el Cuerno ancestral**, que nunca se consume.

Se pide:

- Saber si un amuleto **doma** a un dragón.
- Que un domador pueda **usar un amuleto de su cofre sobre un dragón**. Si el amuleto es de los que se gastan, se pierde, doma o no al dragón. Si doma, el dragón pasa al establo. No se puede usar un amuleto que no está en el cofre, ni hacerlo con el establo completo. En caso de no cumplir alguna regla, defina de qué manera debe responder.

---

## Punto 3: ¡A duelo! (3 puntos)

Un domador puede desafiar a otro a un duelo: cada uno pone a su dragón de mayor nivel y gana el de mayor nivel (si empatan, gana quien **fue desafiado**). El dragón ganador sube de nivel (salvo que ya esté en el nivel máximo), y queda registrado que su domador venció al otro. Para duelar, los dos domadores tienen que tener al menos un dragón: hay que validarlo antes de empezar.

En su viaje, un domador quiere superar distintos **desafíos**:

- **Duelistas del camino:** se superan venciéndolos en un duelo.
- **Torneos:** adentro hay desafíos de cualquier tipo, duelistas e incluso otros torneos. Un torneo se supera superando todos sus desafíos.

Se pide:

- Que un domador pueda **desafiar a otro**.
- Saber si un domador **superó un desafío**.
- Mostrar por consola cómo **entrenarías a tu dragón para superar el Torneo del Valle**: adentro hay un aprendiz con un dragón de nivel 12 y la maestra Ember con un dragón de nivel 20 (para este parcial, ninguno de los dos evoluciona). Mostrá también cómo se consulta si superaste ese torneo.
- Modelar **el Gran Torneo de la Cumbre**, donde hay que superar el Torneo del Valle y a la domadora de élite **Zafira**, cuyo equipo es un único dragón de nivel 45 (si no es de tu familia, alcanza con modelarlo como una especie sin evolución).

---

## Punto 4: ¿Sos un Maestro Domador? (2 puntos)

Cada domador tiene su propio criterio para considerarse Maestro Domador, y puede cambiarlo a lo largo de su viaje:

- **Campeón:** superó el Gran Torneo de la Cumbre.
- **Veterano:** su dragón de mayor nivel es de nivel 50 o más.
- **Imbatible:** venció a más de 8 domadores distintos.
- **Exigente:** cumple a la vez una lista de criterios, que se define para cada domador exigente (puede incluir cualquiera de los anteriores, y también otros exigentes).

Se pide saber si un domador **es Maestro Domador**, y mostrar cómo tu domador **cambia de criterio**, incluyendo cómo quedaría configurado como exigente.

---

## Punto Bonus: ¡Brilla Lumia! (1 punto extra)

Agregar a **Lumia**, que evoluciona a **Lumiara** (sin evolución). Lumia no evoluciona por nivel: lo hace solamente si se le da una Gema Lunar y ya tiene nivel 25 o más.

Se pide que un dragón pueda **recibir una Gema Lunar**. Si no evoluciona con la gema, o todavía no tiene el nivel necesario, la operación debe fallar: no puede terminar como si nada hubiera pasado.

---

**Nota:** la nota es la suma de los puntos obtenidos, con un máximo de 10. Se aprueba con 6. Los puntos 1 a 4 suman 10; el bonus es opcional y suma 1 punto extra.
