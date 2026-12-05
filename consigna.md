# Operación Canje – 2026

**Parcial de práctica – Paradigma de Objetos**

Las redes sociales son lo mejor que nos pasó: tenemos creadores de contenido con una creatividad que no tiene techo y una audiencia que comparte, comenta y hace dúo con cualquier cosa. El problema, claro está, es el negocio que hay detrás. Las marcas pagan campañas que nadie sabe medir, los "resultados" se presentan en un PowerPoint lleno de flechas para arriba, y cada trimestre aparece un gasto en "activaciones digitales" que nadie recuerda haber aprobado.

El área de marketing jura que "el engagement estuvo increíble". Por las dudas, nosotros vamos a modelarlo.

## Punto 1 – ¿Y esto cuánto nos costó?

Se necesita modelar las campañas publicitarias que contrata una marca. Cada campaña debe poder calcular su **costo total**. Toda campaña puede tener creadores de contenido que participan, algunos de ellos muy conocidos en el ambiente, como "la Tía Reels", "Pancho Gamer" o "Nico Motivación". Todo cálculo monetario está expresado en miles de dólares.

- **Campaña de unboxing:** es el monto base de la campaña, al que se le suman 2 mil dólares si incluye un código de descuento, o mil en caso contrario.
- **Campaña del Hot Sale:** tiene un monto base de 15 mil dólares, los creadores que participan siempre son los mismos, y se le suman 4 mil dólares si participan hasta dos creadores. Si participan más de dos no se adiciona nada, porque "se reparten el alcance".
- **Campañas cruzadas:** están formadas por sub-campañas que pueden ser de cualquier tipo (incluso otras campañas cruzadas). El costo total es el monto base + la sumatoria de los montos extra de cada sub-campaña.

## Punto 2 – ¿Quién firma esto?

El sistema también debe gestionar a los gerentes de marketing. Cualquiera de ellos puede tener campañas contratadas, y conocemos el presupuesto que manejan. Para **contratar una campaña**, en primer lugar tiene que tener presupuesto (no se puede contratar nada con el presupuesto agotado), y además:

- Los gerentes **de la vieja escuela** tienen que tener un creador de confianza participando en la campaña.
- Los gerentes **data-driven** tienen que tener un presupuesto mayor al 80% del costo total de la campaña.

Queremos que incorpore esta funcionalidad tomando en cuenta las validaciones pedidas por el negocio y, en caso de no cumplir alguna regla, defina de qué manera debe responder. Claramente los gerentes pueden cambiar de estilo de gestión en diferentes momentos. La solución debe ser flexible.

## Punto 3 – Cierre de trimestre

- Nos interesa conocer las **campañas que quemaron la caja** de un gerente: aquellas cuyo costo total supera los 20 mil dólares.
- Cada vez que **sube el dólar**, todas las campañas que contrató un gerente aumentan su monto base en mil dólares.

## Punto 4 – El pitch de la agencia

Las agencias de publicidad les presentan ideas a los gerentes, y el gerente las transforma en lanzamientos planificados. Las ideas tienen una descripción, una fecha de presentación y una fecha de lanzamiento prevista. A veces el gerente las acepta como están, o de lo contrario las toma pero con fecha de lanzamiento un año adelante ("lo vemos para el próximo año fiscal").

- Los gerentes **de la vieja escuela** solamente aceptan tal cual las ideas que contengan en su descripción alguna de las palabras clave que les pasa su community manager, como por ejemplo "viral", "challenge" o "sorteo".
- Los gerentes **data-driven** aceptan tal cual las ideas cortas (tienen menos de 2 meses entre la fecha de presentación y la fecha de lanzamiento).
