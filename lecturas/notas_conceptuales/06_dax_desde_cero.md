# S2 · Lectura 6: DAX desde cero (30 min)

DAX (Data Analysis Expressions) es el lenguaje de fórmulas de Power BI. Se parece a las fórmulas de Excel, con una diferencia que lo cambia todo: en Excel una fórmula apunta a celdas; en DAX apunta a columnas y tablas, y el resultado depende de los filtros activos en el momento de calcular.

## Tres cosas que se pueden crear con DAX

| Objeto | Qué hace | Cuándo se calcula | Ejemplo en Aurora |
| --- | --- | --- | --- |
| Columna calculada | Agrega una columna a una tabla, calculada fila por fila | Al actualizar el modelo; queda guardada | `mismo_usuario` en `fPagos` |
| Medida | Resume muchas filas en un valor (suma, conteo, porcentaje) | Cada vez que un visual la muestra | `Total pagos`, `% mismo usuario` |
| Tabla calculada | Crea una tabla nueva a partir de otras | Al actualizar el modelo | `dCalendario` generada con `CALENDAR` |

Regla práctica: si la respuesta es una característica de cada registro ("¿este pago lo aprobó quien lo registró?"), es una columna. Si la respuesta resume registros ("¿qué porcentaje de pagos?"), es una medida. Los indicadores de un tablero de control son siempre medidas, porque deben responder a los filtros del usuario.

## Contexto de fila

Una columna calculada mira una fila a la vez. En la fórmula

```
mismo_usuario = IF ( fPagos[usuario_registra] = fPagos[usuario_aprueba], 1, 0 )
```

Power BI compara las dos columnas en la fila 1, escribe 1 si coinciden o 0 si no, pasa a la fila 2, y así con las 1.808 filas. Eso es el contexto de fila: "la fila en la que estoy".

## Contexto de filtro

Una medida calcula sobre las filas que dejan pasar los filtros: segmentaciones, filas y columnas del visual, filtros de página. La misma medida

```
Total pagos = SUM ( fPagos[valor] )
```

muestra $10.312.513.775 en una tarjeta sin filtros, y una cifra distinta para cada tienda en una tabla por tienda. Ninguna está mal: cambió el contexto de filtro. La pregunta que hay que hacerse antes de leer cualquier medida es **¿qué filas quedan?**

## CALCULATE: cambiar los filtros antes de calcular

`CALCULATE` es la función más importante de DAX. Toma una expresión y la evalúa con filtros agregados, quitados o reemplazados.

```
Pagos = COUNTROWS ( fPagos )
Pagos mismo usuario = CALCULATE ( [Pagos], fPagos[mismo_usuario] = 1 )
% mismo usuario = DIVIDE ( [Pagos mismo usuario], [Pagos] )
```

En Aurora, sin filtros, `% mismo usuario` da 1,00 % (18 de 1.808 pagos). Es el indicador de control de segregación de funciones de la matriz de Aurora.

Dos funciones acompañan a `CALCULATE` con frecuencia:

- `ALL ( tabla )` quita los filtros de una tabla. Sirve para calcular el porcentaje sobre el total de la cadena aunque el visual esté filtrado por tienda.
- `USERELATIONSHIP ( columna1, columna2 )` activa una relación inactiva solo dentro de esa medida (lectura 5).

## Iteradores: SUMX y AVERAGEX

`SUM` suma una columna que ya existe. `SUMX` recorre una tabla fila por fila, calcula una expresión en cada fila y suma los resultados. Se usa cuando lo que se suma no existe como columna. Por ejemplo, el valor de los pagos que superan el límite de aprobación del cargo que los aprobó requiere comparar, fila por fila, el valor del pago con el límite.

## Funciones de tiempo

Funciones como `DATEADD` o `TOTALYTD` comparan periodos (mes contra mes anterior, acumulado del año). Solo funcionan si el modelo tiene una tabla `dCalendario` continua, marcada como tabla de fechas y relacionada con los hechos.

## Buenas prácticas del curso

1. Use `DIVIDE` en lugar de `/`: devuelve vacío en lugar de error si el denominador es cero.
2. Construya medidas sobre medidas: `% mismo usuario` usa `[Pagos]`, no repite `COUNTROWS`.
3. Guarde todas las medidas en una tabla vacía `_Medidas`.
4. Documente cada medida en un diccionario: nombre, fórmula, interpretación y umbral.
5. Verifique contra la fuente: el total sin filtros debe coincidir con el CSV.

## Autoevaluación

1. ¿Por qué `% mismo usuario` debe ser una medida y no una columna calculada?
2. En una tabla por tienda, ¿qué filas quedan cuando Power BI calcula `Total pagos` para T07?
3. ¿Qué tendría que cambiar para que el porcentaje de T07 se calcule sobre el total de la cadena?
