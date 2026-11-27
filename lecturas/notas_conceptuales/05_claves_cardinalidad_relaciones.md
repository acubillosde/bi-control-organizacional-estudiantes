# S2 · Lectura 5: claves, cardinalidad y relaciones (15 min)

Una relación conecta dos tablas mediante una columna que ambas comparten. En Power BI, la relación decide por dónde viaja un filtro: si está mal definida, el tablero muestra cifras que parecen correctas y no lo son.

## Claves

- **Clave primaria**: identifica cada fila de una tabla y no se repite. `id_tienda` en `dTiendas`.
- **Clave foránea**: la misma columna en otra tabla, donde sí se repite. `id_tienda` en `fPagos` aparece en cada pago de esa tienda.
- Una relación une una clave primaria (lado 1) con una clave foránea (lado muchos).

## Cardinalidad

Dice cuántas filas de una tabla corresponden a una fila de la otra.

```mermaid
erDiagram
    dTiendas ||--o{ fPagos : "1 a muchos"
    fPagos ||--|| fPuntaje : "1 a 1 (ilustrativo)"
    fPagos }o--o{ fVentas : "muchos a muchos por id_tienda (error)"
```

La tabla `fPuntaje` es ilustrativa: Aurora no la tiene.

| Tipo | Significado | Ejemplo en Aurora | Uso |
| --- | --- | --- | --- |
| Uno a muchos (1:\*) | Una fila de la dimensión corresponde a muchas filas del hecho | Una tienda tiene muchos pagos | La relación normal entre dimensión y hecho |
| Uno a uno (1:1) | Una fila corresponde a exactamente una fila | Un pago y su puntaje de riesgo, si estuvieran en tablas separadas | Poco frecuente; suele indicar que dos tablas podrían ser una |
| Muchos a muchos (\*:\*) | Las dos columnas se repiten | `fPagos` y `fVentas` unidas por `id_tienda` | Casi siempre es una señal de error: falta una dimensión compartida |

## Dirección del filtro

En Power BI, el filtro viaja del lado 1 al lado muchos: al seleccionar la tienda T07 en `dTiendas`, quedan solo los pagos y las ventas de T07. Es la **dirección simple** y debe ser la opción por defecto.

La **dirección bidireccional** ("Ambas") deja que el filtro viaje también del hecho a la dimensión. Resuelve casos puntuales, pero activada en varias relaciones crea caminos ambiguos y cifras incorrectas. Regla del curso: se justifica por escrito cada relación bidireccional.

## Relaciones activas e inactivas

Entre dos tablas solo puede haber una relación activa (línea continua en el panel de modelo). Las demás quedan inactivas (línea punteada) y se usan solo dentro de una medida con la función `USERELATIONSHIP`.

Esto ocurre cuando una dimensión cumple dos papeles (dimensión de rol):

- En Aurora, `dCalendario` se relaciona con `fPagos` por `fecha_aprobacion` (activa: cuándo se autorizó) y por `fecha_pago` (inactiva: cuándo salió el dinero). Cuál queda activa depende de la pregunta y se documenta.
- `dEmpleados` se relaciona con `fPagos` por `usuario_aprueba` (activa) y podría relacionarse también por `usuario_registra` (inactiva).

Para el control, las dimensiones de rol son centrales: la prueba "quien registra no aprueba" compara precisamente los dos papeles del mismo empleado.

## Errores frecuentes

1. Relacionar dos tablas de hechos entre sí (pagos con ventas): genera muchos a muchos y totales inflados.
2. Dejar claves repetidas en una dimensión: Power BI no permite la relación 1 a muchos o la convierte en muchos a muchos.
3. Activar la dirección "Ambas" en todas las relaciones "para que funcione".
4. Usar la jerarquía automática de fechas de Power BI en lugar de una tabla `dCalendario`.

## Autoevaluación

1. ¿Cuál es la clave primaria de `dProveedores` y dónde aparece como clave foránea?
2. ¿Por qué una relación muchos a muchos entre dos hechos suele ser un error?
3. ¿Qué pregunta de auditoría necesita la relación inactiva por `fecha_pago`?
