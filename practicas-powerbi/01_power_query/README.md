# Práctica 01 · ETL con Power Query

**Unidad:** U1 (y U2 para calidad de datos) · **RA:** RA1, RA2 · **Se usa en:** Taller T1 (semana 2) y Avance 1. En el S1 solo se hace una demostración de 20 minutos de los pasos 1 y 2
**Tiempo estimado:** unas 5 h dentro del T1 (5.5 h con la documentación)

La solución de referencia ([`consultas.m`](consultas.m) completo) se publica después de la entrega del Avance 1.

## Objetivo

Construir una canalización ETL reproducible que cargue los datos de COAGUA, les asigne tipos, derive columnas de control y genere una tabla calendario con festivos y una tabla de excepciones de calidad.

## Paso a paso

1. **Parámetro de ruta.** *Inicio → Transformar datos → Administrar parámetros → Nuevo*. Nombre: `RutaDatos`, tipo: Texto, valor: la ruta de la carpeta `datos\` terminada en `\`. Así el archivo funciona en cualquier equipo con solo cambiar el parámetro.
2. **Función auxiliar.** Cree una consulta en blanco llamada `fnLeerCsv` y pegue el primer bloque de [`consultas.m`](consultas.m). Todas las tablas usan esta función. Se escribe una sola vez y se reutiliza (principio DRY).
3. **Calendario.** Cree `dFestivos` y después `dCalendario` (bloques 2 y 3): el calendario consulta la lista de festivos.
4. **Sus consultas.** Cree una consulta por cada archivo de `datos/integrador/` que su modelo necesite y asigne los tipos de dato. Decida si cada tabla es un hecho o una dimensión, nómbrela con el prefijo `f` o `d` y justifique la decisión (lectura 2).
5. **Columnas de control.** Derive estas columnas con esos nombres, que usan las medidas del curso. Escriba la lógica, ubique cada una en la tabla que corresponda y explique **qué control de auditoría habilita**:

   La verificación [V03 de Aurora](../../casos/verificacion_aurora.md) muestra cómo construir columnas de control en Power Query.

   | Columna | Control que habilita |
   |---|---|
   | `factura_normalizada` | Duplicados aproximados |
   | `primer_digito` | Ley de Benford |
   | `mismo_usuario` | Segregación de funciones |
   | `limite_aprobador`, `sobre_limite` | Cumplimiento de la política de atribuciones |
   | `monto_redondo` | Montos redondos (prueba de razonabilidad) |
   | `cuenta_de_empleado` | Proveedores con la cuenta bancaria de un empleado |
   | `calificacion_esperada` | Coherencia entre la mora y la calificación de cartera |
   | `fuera_de_politica` | Topes de monto y rangos de tasa por línea |

6. **Perfilado.** *Vista → Calidad de columna, Distribución de columnas y Perfil de columna*. Por defecto el perfilado usa las primeras 1.000 filas: cámbielo a "basado en todo el conjunto de datos" en la barra de estado. Anote en una tabla los porcentajes de válidos, errores y vacíos de las columnas clave.
7. **Tabla de excepciones.** Cree `tExcepcionesCalidad` con las reglas que su equipo escribió en el L1: una fila por registro que incumple, con el nombre de la regla. Responda: ¿cuántos registros incumplen cada regla? ¿Cuál es un problema de calidad del dato y cuál es un posible problema de control?
8. **Cargar.** *Cerrar y aplicar*. Desactive la carga de `fnLeerCsv`, que es una función, no una tabla.
9. *(Opcional, con el T4)* Cargue en Power Query las tablas de alertas y de puntajes con los archivos que recibe con el enunciado del T4 (van en `datos/resultados/`).

## Entregable
El del [T1](../../unidad-1/actividades.md#t1): `.pbix` con todas las consultas y una tabla (en una página del informe o en un comentario) con los resultados del perfilado y del paso 6, más el documento del flujo.

## Si algo falla
- **"No se encontró el archivo"**: revise que `RutaDatos` termine en `\` y que no tenga comillas de más.
- **Las fechas aparecen como texto o con error**: las fechas vienen en formato ISO (`aaaa-mm-dd`). Use el paso `Table.TransformColumnTypes` del script, no la detección automática.
- **`tasa_ea` sale multiplicada por 10.000**: falta el argumento de referencia cultural `"en-US"` en el cambio de tipo, que se usa para leer el punto decimal.
