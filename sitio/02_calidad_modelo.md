# Módulo 02 · U2 · Calidad, modelo e indicadores

<div class="metadatos" markdown="1">
<p markdown="1"><strong>⏱️ Tiempo</strong> 21 minutos (V07 a V09)</p>
<p markdown="1"><strong>📍 Dónde</strong>Power BI (DAX y modelo) y Python</p>
<p markdown="1"><strong>🧰 Herramientas</strong>Power BI Desktop, el cuaderno `verificacion_aurora.ipynb`</p>
<p markdown="1"><strong>📅 Agenda</strong>Sábado 2, bloques B1 y B2 (U2): teoría del modelo sobre Aurora, el indicador de segregación en tres medidas, laboratorio L2 (parte 1) y matriz de indicadores de Aurora. Evidencia: participación, `.pbix` del L2 y la matriz de indicadores</p>
</div>

<div class="ruta" markdown="1">
![Ruta del módulo 02: de los datos a la decisión, con las etapas de este módulo resaltadas](../assets/ruta_02.svg)
</div>

El correo de Andrés Mejía trae tres números para «el pago del mes». Este módulo no elige el mejor: **define** uno, lo escribe una sola vez y mide si el maestro de proveedores es confiable.

## Al terminar usted va a…

- Explicar por qué tres cifras distintas pueden ser correctas y qué falta para decidir cuál es «el pago del mes».
- Medir la calidad de un maestro con reglas en DAX, sin corregirlo todavía.
- Poner el umbral de cada indicador en un semáforo y entender por qué el color depende del nivel de agregación.

## Conceptos de este módulo

| Concepto | Qué es, en una frase | Una analogía | Para leer más |
|---|---|---|---|
| **Relación inactiva** | Una relación que existe en el modelo pero solo se usa cuando una medida la pide con `USERELATIONSHIP`. | Una puerta que solo se abre con llave. | [Nota 5](../lecturas/notas_conceptuales/05_claves_cardinalidad_relaciones.md) |
| **Contexto de filtro** | Los filtros activos (mes, tienda…) que cambian lo que calcula una medida. | La misma pregunta a distintos grupos da distintas respuestas. | [Nota 6](../lecturas/notas_conceptuales/06_dax_desde_cero.md) |
| **Dimensiones de calidad** | Completitud, unicidad, validez, consistencia, oportunidad y exactitud. | Los seis exámenes que un dato debe aprobar. | [Verificación V08](../casos/verificacion_aurora.md#v08--mida-la-calidad-del-maestro-con-reglas-en-dax) |
| **Definición única** | Una medida con nombre y fórmula que todos usan para la misma cifra. | Una sola hora oficial para toda la oficina. | [Verificación V07](../casos/verificacion_aurora.md#v07--reproduzca-los-tres-números-de-marzo) |
| **Umbral** | El valor desde el cual un indicador cambia de color. | La marca roja del termómetro. | [Verificación V09](../casos/verificacion_aurora.md#v09--ponga-los-umbrales-de-la-matriz-en-un-semáforo) |

## Teoría de este módulo

Si quiere entender el porqué antes o después de construir:

- [Entender los datos: gobierno y calidad](../teoria/02_entender_datos.md): Conocer de dónde vienen los datos, quién responde por ellos y qué tan confiables son antes de usarlos.
- [Modelar los datos](../teoria/04_modelar.md): Organizar las tablas para que una pregunta de negocio se responda con la menor ambigüedad posible.
- [Medir: la capa semántica](../teoria/05_medir_capa_semantica.md): Escribir una sola vez qué significa cada cifra, para que todos los tableros digan lo mismo.

## Antes de empezar

- [ ] Terminó el [módulo 01](01_datos_a_decision.md): tiene `fPagos`, el calendario y las columnas de control.
- [ ] Leyó las [notas 4 a 6](../lecturas/notas_conceptuales/README.md) (opcional, 65 minutos en total según el cronograma).

## Pasos

### Paso 1 · V07 · Reproduzca los tres números de marzo

**Prediga primero** (anótelo en papel antes de tocar el computador): Marzo de 2025: ¿cuánto sumó «el pago del mes» según la fecha de aprobación? ¿Según la fecha de pago? ¿Y sin duplicados? ¿Por qué no coinciden?

1. **Construya en Power BI.** Reproduzca las tres cifras del correo de marzo y descubra por qué las tres son ciertas. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V07](../casos/verificacion_aurora.md#v07--reproduzca-los-tres-números-de-marzo). Use fPagos y dCalendario. **Visual:** Tres tarjetas con segmentador de mes (3).
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V07. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=6) esta es la fase 6 de 15. Si quiere repasar el porqué, lea la teoría: [Medir: la capa semántica](../teoria/05_medir_capa_semantica.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V07.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V07 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Por fecha de aprobación | $958,0 millones |
    | Por fecha de pago | $956,8 millones |
    | Aprobación sin duplicados | $909,7 millones |
    | Pagos duplicados en marzo | 4 pagos · $48,3 millones |

### Paso 2 · V08 · Mida la calidad del maestro con reglas en DAX

**Prediga primero** (anótelo en papel antes de tocar el computador): Sobre el maestro SIN limpiar: ¿cuántos proveedores tienen la ciudad mal escrita? ¿Cuántos NIT están repetidos?

1. **Construya en Power BI.** Escriba reglas de calidad en DAX sobre el maestro sin limpiar. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V08](../casos/verificacion_aurora.md#v08--mida-la-calidad-del-maestro-con-reglas-en-dax). Use proveedores_crudo y dProveedores. **Visual:** Dos tarjetas.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V08. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=7) esta es la fase 7 de 15. Si quiere repasar el porqué, lea la teoría: [Entender los datos: gobierno y calidad](../teoria/02_entender_datos.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V08.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V08 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Ciudades fuera de lista | 8 de 47 |
    | NIT repetidos | 1 |
    | Proveedor del NIT repetido | P047 repite el NIT de P009 |

### Paso 3 · V09 · Ponga los umbrales de la matriz en un semáforo

**Prediga primero** (anótelo en papel antes de tocar el computador): Con los umbrales de la matriz, ¿qué color tendrá cada indicador de Aurora: verde, amarillo o rojo?

1. **Construya en Power BI.** Lleve los umbrales de la matriz de indicadores a un semáforo. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V09](../casos/verificacion_aurora.md#v09--ponga-los-umbrales-de-la-matriz-en-un-semáforo). Use fPagos y fVentas. **Visual:** Una matriz con indicador, valor y estado, con formato condicional.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V09. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=8) esta es la fase 8 de 15. Si quiere repasar el porqué, lea la teoría: [Medir: la capa semántica](../teoria/05_medir_capa_semantica.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V09.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V09 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Días de factura a pago | 16,2 → Amarillo (meta 15, alerta 20) |
    | Devoluciones sobre ventas (todas las tiendas) | 0,82% → Verde |
    | Devoluciones de T03 en septiembre | 4,17% → Rojo (póngalo con filtro de tienda y mes) |
    | Pagos con el mismo usuario | 1,00% → Rojo (umbral 0%) |
    | Pagos duplicados | 16 → Rojo (umbral 0 sin explicar) |

## Si algo sale mal

| Verificación | Síntoma | Causa probable y qué hacer |
|---|---|---|
| V07 | Si «por pago» da lo mismo que «por aprobación» | la relación con fecha_pago sigue inactiva sin `USERELATIONSHIP`, o la usó en la medida equivocada. Si los duplicados son 0, falta `factura_normalizada`. |
| V08 | Si le da 6 en lugar de 8 | usó `=`, que ignora las mayúsculas: «medellín» pasa como válida. Con `EXACT` sí la marca. |
| V09 | Si todo le sale verde | mire el nivel de agregación: el promedio de las 12 tiendas esconde a T03. Pruebe la tarjeta con el filtro de tienda y mes. |

## Lo que aprendió

- Los tres números son correctos; lo que falta es una definición escrita. La relación inactiva explica una diferencia y los duplicados explican la otra.
- Un error de calidad se corrige o se excluye; una señal de control se investiga. La regla queda como medida y se repite cada mes.
- El mismo dato da un color distinto según el nivel y el umbral. Por eso el umbral se justifica y se acuerda con la junta.

## Lo que viene

En el [módulo 03](03_tablero_mensaje.md) llevará estos indicadores a un tablero y aprenderá a escribir un titular que afirme una conclusión.

## Ahora hágalo usted en COAGUA

Su equipo define con COAGUA qué es «un pago», escribe las medidas de control y construye la matriz de indicadores con umbral, responsable y frecuencia.

- Modelo estrella y medidas: [práctica 02 · Modelo de datos](../practicas-powerbi/02_modelo_datos/README.md) y [práctica 03 · DAX](../practicas-powerbi/03_dax/README.md).
- Matriz de indicadores de control de COAGUA: [actividades de la unidad 2](../unidad-2/actividades.md).

!!! note "Sin respuestas"
    COAGUA es el caso de su equipo: aquí no hay cifras ni soluciones suyas. Lo que aprendió con Aurora es el método, y sus hallazgos no se trasladan a COAGUA.
