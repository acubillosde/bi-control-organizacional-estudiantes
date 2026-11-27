# S1 · Lectura 2: hechos, dimensiones y granularidad (20 min)

Un modelo analítico separa los datos en dos clases de tablas: las que registran eventos que se miden (hechos) y las que describen el contexto de esos eventos (dimensiones). La primera decisión, antes que cualquier otra, es la granularidad: qué representa una fila de la tabla de hechos.

## Tabla de hechos

Registra eventos del negocio que se pueden medir: un pago, una venta, un desembolso. Tiene muchas filas, pocas columnas descriptivas y columnas numéricas que se suman o cuentan (valor, cantidad, días de mora). También tiene las claves que la conectan con las dimensiones.

- En Aurora: `pagos.csv` (1.808 filas) y `ventas_diarias.csv` (4.371 filas).
- Convención del curso: su nombre empieza por **f** (`fPagos`, `fVentas`).

## Tabla de dimensión

Describe el quién, qué, dónde y cuándo de los hechos. Tiene pocas filas, muchas columnas de texto y una clave que no se repite. Se usa para filtrar y agrupar.

- En Aurora: `tiendas.csv` (12 filas: nombre, ciudad, metros cuadrados), `proveedores.csv` (47), `empleados.csv` (36) y una tabla calendario (un día por fila).
- Convención del curso: su nombre empieza por **d** (`dTiendas`, `dCalendario`).

Una forma práctica de distinguirlas: si la pregunta es "¿cuánto?" o "¿cuántos?", la respuesta sale de un hecho. Si la pregunta es "¿por quién?", "¿en qué tienda?" o "¿en qué mes?", la respuesta sale de una dimensión.

## Granularidad

Es el nivel de detalle de una fila de hechos. Se declara en una frase que empieza con "una fila = …".

| Tabla de Aurora | Granularidad | Qué permite auditar | Qué no permite |
| --- | --- | --- | --- |
| `pagos.csv` | Una fila = un pago | Quién registró y aprobó cada pago; pagos duplicados; pagos antes de aprobación | Nada por debajo del pago (por ejemplo, las líneas de la factura) |
| `ventas_diarias.csv` | Una fila = una tienda en un día | Días sin registro (los 9 días de T07 en junio); devoluciones por día | Qué vendió cada cajero o cada ticket |

Tres reglas para decidir la granularidad:

1. **Se elige la más fina que se necesite auditar.** Agregar (de día a mes) siempre es posible; desagregar (de mes a día) no.
2. **Cada tabla de hechos tiene una sola granularidad.** Mezclar filas de pagos con filas de totales mensuales en la misma tabla duplica cifras.
3. **Dos hechos de granularidad distinta no se relacionan entre sí.** Se comparan a través de las dimensiones que comparten (lectura 5).

## Por qué importa para el control

La granularidad define qué pruebas de auditoría son posibles. Si Aurora guardara solo ventas mensuales, el hueco de T07 del 10 al 18 de junio quedaría escondido dentro del total del mes. Si los pagos se guardaran agregados por proveedor, la prueba de segregación de funciones (quien registra no aprueba) sería imposible.

## Autoevaluación

1. Escriba la granularidad de `tiendas.csv` y explique por qué no es una tabla de hechos.
2. ¿Qué prueba de control perdería Aurora si guardara los pagos agregados por mes?
3. Piense en una tabla de su organización: ¿qué representa una fila?
