# Práctica 02 · Modelo de datos (esquema estrella)

**Unidad:** U2 · **RA:** RA1 · **Se usa en:** Laboratorio L2 (S2), Taller T2, Avance 1

La solución de referencia se publica después de la entrega del Avance 1.

Antes de construir, lea las notas [2 · Hechos, dimensiones y granularidad](../../lecturas/notas_conceptuales/02_hechos_dimensiones_granularidad.md), [4 · Tipos de modelos de datos](../../lecturas/notas_conceptuales/04_tipos_de_modelos.md) y [5 · Claves, cardinalidad y relaciones](../../lecturas/notas_conceptuales/05_claves_cardinalidad_relaciones.md). Usan ejemplos de Tiendas Aurora; el diseño del modelo de COAGUA es trabajo de su equipo.

## Preguntas que su equipo debe responder
1. ¿Qué representa una fila de cada archivo de [`datos/integrador/`](../../datos/README.md#integrador)?
2. ¿Qué tablas son hechos y cuáles dimensiones?
3. ¿Qué cardinalidad y qué dirección de filtro tiene cada relación? Justifique cada una.
4. ¿Qué relación queda inactiva y por qué?
5. ¿Cómo se compara lo pagado con lo presupuestado sin relacionar dos tablas de hechos?

## Lista de verificación
- [ ] La cifra de control de pagos del modelo concilia con el archivo CSV.
- [ ] `dCalendario` está marcada como tabla de fechas.
- [ ] Las claves foráneas de las tablas de hechos están ocultas.
- [ ] Las medidas están en la tabla `_Medidas`.

## Errores frecuentes
- Relacionar `fPagos` con `fCreditos`: son procesos distintos, sin clave común.
- Dejar activa la dirección de filtro "Ambas" en todas las relaciones: genera ambigüedad y resultados incorrectos.
- Usar la jerarquía automática de fechas en lugar de `dCalendario`: rompe la inteligencia de tiempo.
- Calcular KPIs con columnas calculadas en lugar de medidas: no responden a los filtros del usuario.
