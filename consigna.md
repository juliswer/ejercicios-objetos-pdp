# Operación Estreno – Parcial de práctica

**Paradigma de Objetos**

Producir una serie en Argentina es una experiencia única: tenés un guion brillante, un presupuesto que se evapora en la segunda semana de rodaje y un productor que jura que "el proyecto es un éxito asegurado". El sistema con el que hoy se lleva todo es una planilla compartida que nadie se anima a ordenar, porque "la última vez que alguien la tocó, se perdieron tres temporadas".

Nos pidieron modelar el mundo de los proyectos audiovisuales con el paradigma de objetos. Todo cálculo monetario está expresado en **millones de dólares**.

*Aclaración: no hace falta escribir getters ni setters. Alcanza con declarar los atributos e indicar cuáles tienen accessors. Si algo del enunciado te parece ambiguo, elegí la lectura más razonable y dejala escrita como suposición en un comentario.*

---

## Punto 1 – Cuánto sale y si pega (3 puntos)

Todo proyecto tiene un título, una fecha de estreno, un puntaje de crítica (de 1 a 10) y un presupuesto base. Hay tres tipos de proyecto:

- **Películas:** conocemos su duración en minutos. Su costo total es el presupuesto base más 0,5 si dura más de 120 minutos, o más 0,2 en caso contrario.
- **Series:** conocemos su cantidad de temporadas. Su costo total es el presupuesto base más 0,8 por cada temporada, pero el adicional por temporadas nunca puede superar los 4.
- **Antologías:** están formadas por partes que pueden ser proyectos de cualquier tipo (incluso otras antologías). Su costo total es su presupuesto base más la suma de los costos totales de sus partes.

Queremos saber si un proyecto es **destacado**. En general, un proyecto es destacado si su puntaje de crítica es **7 o más** y **se estrenó hace menos de 90 días**, y además:

- las películas deben durar **150 minutos o menos**;
- las series deben tener **más de 2 temporadas**;
- las antologías deben tener **todas sus partes destacadas**.

Se pide:

1. Conocer el **costo total** de un proyecto.
2. Saber si un proyecto es **destacado**.

---

## Punto 2 – De la idea a la pantalla (2 puntos)

Todo proyecto atraviesa estas etapas, siempre en este orden: **Desarrollo → Rodaje → Postproducción → Estrenado**. Un proyecto nace en Desarrollo. Al cambiar de etapa, el proyecto **sigue siendo el mismo**: conserva su título, su puntaje, su presupuesto y todo lo demás. Las antologías tienen su propia etapa como cualquier otro proyecto; avanzar la etapa de una antología no afecta a sus partes.

Reglas de negocio:

- Un proyecto en Estrenado no puede avanzar más.
- Para pasar de Desarrollo a Rodaje, el proyecto debe estar **financiado** (ver punto 3).
- Cuando hay una **suba de insumos**, el presupuesto base de un proyecto aumenta en **0,2**, pero solo si el proyecto está en Desarrollo. En cualquier otra etapa el presupuesto ya está comprometido y no cambia. (En una antología, la suba afecta solo a su propio presupuesto base, no al de sus partes.)

Se pide:

1. Que un proyecto pueda **avanzar de etapa**, teniendo en cuenta las reglas del negocio. En caso de no cumplir alguna, defina de qué manera debe responder.
2. Que un proyecto pueda **recibir una suba de insumos**.

---

## Punto 3 – ¿Quién pone la plata? (3 puntos)

Los productores financian proyectos. De cada productor conocemos su presupuesto disponible y los proyectos que financió. Para **financiar un proyecto**, en primer lugar el productor debe tener presupuesto disponible (no se puede financiar nada con las arcas vacías) y el proyecto **no puede estar ya financiado por otro productor**. Además, cada productor se comporta según su perfil:

- **Independiente:** solo financia proyectos cuyo costo total no supere el **50% de su presupuesto disponible**.
- **De estudio:** solo financia proyectos **destacados**.
- **Mecenas:** solo financia proyectos que estén en **Desarrollo** (no le interesa ver en qué terminan).
- **Exigente:** cumple a la vez una lista de perfiles, que se define para cada productor exigente (puede incluir cualquiera de los anteriores, e incluso otros exigentes).

Cuando un productor financia un proyecto, el costo total se descuenta de su presupuesto disponible. Los productores pueden **cambiar de perfil en cualquier momento**, y queremos que sea fácil incorporar nuevos perfiles a futuro.

Se pide:

1. Que un productor pueda **financiar un proyecto**, teniendo en cuenta las reglas del negocio. En caso de no cumplir alguna, defina de qué manera debe responder.
2. Conocer los **proyectos riesgosos** de un productor: aquellos de los que financió cuyo costo total supera los 10 millones.
3. Que un productor, ante una **suba de insumos**, la aplique a todos los proyectos que financió.
4. Mostrar por consola cómo crearías a un productor independiente, un proyecto en Desarrollo, cómo lo financia, cómo lo hacés avanzar a Rodaje, y cómo el productor **cambia de perfil** a mecenas.

---

## Punto 4 – Pitches y compromisos (2 puntos)

Los guionistas envían propuestas a los productores. Cada propuesta tiene una descripción, una fecha de presentación y una fecha de entrega deseada. Cuando un productor recibe una propuesta, la transforma en un **compromiso** que tiene que cumplir: a veces la acepta **tal cual** y a veces la toma pero con la fecha de entrega **corrida 6 meses hacia adelante** ("hermano, ahora no llego").

Las reglas para aceptar tal cual dependen del perfil del productor:

- **Independiente:** acepta tal cual solo las propuestas cuya descripción contenga **alguna de las palabras clave** que cada independiente tiene definidas (por ejemplo "ópera prima", "documental", "federal").
- **De estudio:** acepta tal cual solo las propuestas con **menos de 60 días** entre la fecha de presentación y la fecha de entrega.
- **Mecenas:** nunca acepta tal cual.
- **Exigente:** acepta tal cual solo si cumple la regla de **todos** los perfiles de su lista.

Además, un productor **no puede registrar más de 3 compromisos por día**, y la descripción de una propuesta no puede estar vacía.

La Cámara de Productores conoce a todos los productores del mercado. Queremos saber qué **productores tienen algún compromiso a vencer en los próximos 30 días**, sin repetir productores.

Se pide:

1. Que un productor pueda **recibir una propuesta** y registrarla como compromiso, teniendo en cuenta las reglas del negocio. En caso de no cumplir alguna, defina de qué manera debe responder.
2. Conocer los **productores con compromisos por vencer** en los próximos 30 días. Se considerará explícitamente la delegación y la implementación de soluciones declarativas.

---

## Punto 5 – En teoría… (2 puntos)

1. Indicar un lugar de su solución donde utilizó **polimorfismo**, uno donde utilizó **herencia** y uno donde utilizó **composición**. Justificar por qué y qué ventajas le dio.
2. Explicar por qué modeló la **etapa del proyecto** y el **perfil del productor** de la forma en que lo hizo, y por qué no subclasificó `Proyecto` por etapa ni `Productor` por perfil.
3. Describir qué es lo mínimo necesario que habría que agregar para incorporar **un nuevo tipo de proyecto** y **un nuevo perfil de productor**. Acompañar con un diagrama de clases.

---

## Punto Bonus – ¡Documental! (1 punto extra)

Agregar los **documentales**: son proyectos que tienen una lista de entrevistados. Su costo total es el presupuesto base más 0,1 por cada entrevistado. Un documental es destacado si cumple las condiciones generales y además tiene **al menos 5 entrevistados**.

Se pide incorporarlos sin modificar nada de lo que ya existe, más allá de lo estrictamente necesario.

---

## Anexo: uso de fechas

Las fechas son objetos inmutables que entienden, entre otros, estos mensajes:

```wollok
const hoy = new Date()
hoy.plusDays(30)      // devuelve una nueva fecha
hoy.plusMonths(6)     // devuelve una nueva fecha
hoy.minusDays(1)      // devuelve una nueva fecha
hoy.between(ayer, manana)  // true si hoy está entre ayer y mañana
hoy - ayer            // diferencia en días entre las dos fechas
```

---

## Nota final

Total: 12 puntos (1 extra por el bonus, con máximo de 12).

| Puntos | Nota |
| --- | --- |
| 11,5 a 12 | 10 |
| 10 a 11,5 | 9 |
| 9 a 10 | 8 |
| 8 a 9 | 7 |
| 7 a 8 | 6 |
| 6 a 7 | Revisión |
| menos de 6 | Desaprobado |
