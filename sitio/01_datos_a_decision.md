# Módulo 01 · U1 · De los datos a la decisión

<div class="metadatos" markdown="1">
<p markdown="1"><strong>⏱️ Tiempo</strong> 34 minutos (V01 a V06, de 4 a 7 minutos cada una)</p>
<p markdown="1"><strong>📍 Dónde</strong>Power BI (Power Query y modelo) y Python</p>
<p markdown="1"><strong>🧰 Herramientas</strong>Power BI Desktop, el cuaderno `verificacion_aurora.ipynb`</p>
<p markdown="1"><strong>📅 Agenda</strong>Sábado 1, bloques B1 y B2 (U1): «De los datos a la decisión» con los pagos de marzo, CRISP-DM, modelo de datos. Evidencia en clase: participación; la verificación se marca ✅/❌ en la tabla de la guía</p>
</div>

<div class="ruta" markdown="1">
![Ruta del módulo 01: de los datos a la decisión, con las etapas de este módulo resaltadas](../assets/ruta_01.svg)
</div>

La gerente de Aurora prometió una sola cifra para toda la cadena, y en marzo la junta recibió tres. Aquí construye, paso a paso, la base que permite explicar por qué.

## Al terminar usted va a…

- Contar y comprobar las filas de las seis tablas antes de analizar nada.
- Limpiar el maestro de proveedores sin destruir el original.
- Construir tres columnas de control y un calendario que revele los días sin ventas.
- Armar un modelo en estrella y explicar por qué no puede responder «ventas por cliente».
- Distinguir un KPI, un KRI y un KCI.

## Conceptos de este módulo

| Concepto | Qué es, en una frase | Una analogía | Para leer más |
|---|---|---|---|
| **ETL** | Extraer, transformar y cargar: dejar los datos listos sin tocar la fuente. | Lavar y pelar las verduras antes de cocinar. | [Nota 1](../lecturas/notas_conceptuales/01_del_dato_a_la_decision.md) |
| **Columna de control** | Una columna nueva que marca si un registro cumple o no una regla. | Un sello de «revisado» en cada factura. | [Verificación V03](../casos/verificacion_aurora.md#v03--construya-tres-columnas-de-control-sobre-pagos) |
| **Hecho y dimensión** | El hecho es lo que se cuenta o se suma (un pago, una venta); la dimensión es por lo que se corta (tienda, proveedor, fecha). | El hecho es la nota de la caja; la dimensión es el cuaderno de clientes. | [Nota 2](../lecturas/notas_conceptuales/02_hechos_dimensiones_granularidad.md) |
| **Granularidad** | Lo que representa exactamente una fila de una tabla. | Una foto por tienda y por día, no por cliente. | [Nota 2](../lecturas/notas_conceptuales/02_hechos_dimensiones_granularidad.md) |
| **CRISP-DM** | Un ciclo de seis fases para trabajar un problema de datos, de entender el negocio a desplegar. | Una receta con pasos que se pueden repetir. | [Nota 3](../lecturas/notas_conceptuales/03_crisp_dm.md) |
| **KPI, KRI y KCI** | Indicadores de desempeño, de riesgo y de control. | Velocímetro, luz de aceite y cinturón de seguridad. | [Verificación V06](../casos/verificacion_aurora.md#v06--calcule-un-kpi-un-kri-y-un-kci) |

## Teoría de este módulo

Si quiere entender el porqué antes o después de construir:

- [Entender el problema](../teoria/01_entender_problema.md): Antes de abrir Power BI hay que saber qué decisión se quiere apoyar y qué sería una anomalía para esta organización.
- [Entender los datos: gobierno y calidad](../teoria/02_entender_datos.md): Conocer de dónde vienen los datos, quién responde por ellos y qué tan confiables son antes de usarlos.
- [Conectar y preparar los datos](../teoria/03_conectar_preparar.md): Traer los datos desde su fuente y dejarlos listos sin alterar el original.
- [Modelar los datos](../teoria/04_modelar.md): Organizar las tablas para que una pregunta de negocio se responda con la menor ambigüedad posible.

## Antes de empezar

- [ ] Hizo el [módulo 00](00_preparacion.md): las seis tablas están cargadas y el ambiente verificado.
- [ ] Una hoja de papel para anotar sus predicciones antes de cada verificación.
- [ ] Leyó la [nota 1](../lecturas/notas_conceptuales/01_del_dato_a_la_decision.md) (opcional, 15 minutos).

## Pasos

### Paso 1 · V01 · Cargue las seis tablas y cuente las filas

**Prediga primero** (anótelo en papel antes de tocar el computador): ¿Cuántas filas cree que tiene pagos? ¿Y ventas_diarias? Anótelo antes de cargar.

1. **Construya en Power BI.** Cargue las seis tablas y cuente sus filas con el perfil de columna sobre **todo** el conjunto de datos. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V01](../casos/verificacion_aurora.md#v01--cargue-las-seis-tablas-y-cuente-las-filas). Use las seis tablas. **Visual:** Transformar datos → Vista → «Perfil de columna basado en todo el conjunto de datos».
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V01. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=1) esta es la fase 1 de 15. Si quiere repasar el porqué, lea la teoría: [Entender los datos: gobierno y calidad](../teoria/02_entender_datos.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V01.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V01 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | tiendas | 12 |
    | empleados | 36 |
    | limites_aprobacion | 4 |
    | proveedores | 47 |
    | pagos | 1.808 |
    | ventas_diarias | 4.371 |

### Paso 2 · V02 · Limpie el maestro sin destruir el original

**Prediga primero** (anótelo en papel antes de tocar el computador): ¿Cuántas ciudades distintas cree que hay en proveedores? ¿Y después de estandarizar? ¿Y cuántos NIT distintos?

1. **Construya en Power BI.** Cree **dProveedores** a partir de la tabla cruda, sin modificar el original. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V02](../casos/verificacion_aurora.md#v02--limpie-el-maestro-sin-destruir-el-original). Use proveedores. **Visual:** Editor de Power Query y panel «Perfil de columna».
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V02. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=2) esta es la fase 2 de 15. Si quiere repasar el porqué, lea la teoría: [Entender los datos: gobierno y calidad](../teoria/02_entender_datos.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V02.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V02 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Filas de dProveedores | 47 |
    | Ciudades distintas antes | 8 |
    | Ciudades distintas después | 5 |
    | NIT distintos (solo dígitos) | 46 de 47 |

### Paso 3 · V03 · Construya tres columnas de control sobre pagos

**Prediga primero** (anótelo en papel antes de tocar el computador): De 1.808 pagos, ¿cuántos cree que aprobó la misma persona que los registró? ¿Y cuántos se aprobaron en fin de semana?

1. **Construya en Power BI.** Agregue tres columnas de control a los pagos. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V03](../casos/verificacion_aurora.md#v03--construya-tres-columnas-de-control-sobre-pagos). Use pagos. **Visual:** Columnas nuevas en Power Query y suma en el perfil de la columna.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V03. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=3) esta es la fase 3 de 15. Si quiere repasar el porqué, lea la teoría: [Conectar y preparar los datos](../teoria/03_conectar_preparar.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V03.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V03 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Suma de mismo_usuario | 18 |
    | Suma de aprobacion_dia_no_habil | 14 |
    | factura_normalizada de FV-2269 | 2269 |

### Paso 4 · V04 · Cree el calendario y encuentre los días sin ventas

**Prediga primero** (anótelo en papel antes de tocar el computador): La tienda T07 debería vender los 30 días de junio. ¿Cuántos días sin ventas cree que tiene?

1. **Construya en Power BI.** Cree el calendario y busque los días en que una tienda no tiene ventas. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V04](../casos/verificacion_aurora.md#v04--cree-el-calendario-y-encuentre-los-días-sin-ventas). Use ventas_diarias y un calendario nuevo. **Visual:** Tarjeta con dos segmentadores: tienda y mes.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V04. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=4) esta es la fase 4 de 15. Si quiere repasar el porqué, lea la teoría: [Modelar los datos](../teoria/04_modelar.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V04.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V04 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Días sin ventas de T07 en junio | 9 |
    | Filas esperadas de fVentas (12 tiendas × 365 días) | 4.380 |
    | Filas reales | 4.371 |
    | Si quita el segmentador de tienda | 0 (otras tiendas sí vendieron esos días) |

### Paso 5 · V05 · Arme la estrella de ventas y pida «ventas por cliente»

**Prediga primero** (anótelo en papel antes de tocar el computador): ¿Cuánto suman las ventas de 2025? ¿Qué tienda vende más? ¿Puede el modelo decir ventas por cliente?

1. **Construya en Power BI.** Relacione las tablas en estrella y pida «ventas por cliente» para ver qué no puede responder el modelo. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V05](../casos/verificacion_aurora.md#v05--arme-la-estrella-de-ventas-y-pida-ventas-por-cliente). Use fVentas, dTiendas, dCalendario. **Visual:** Matriz con tiendas en las filas y tarjeta con el total.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V05. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=5) esta es la fase 5 de 15. Si quiere repasar el porqué, lea la teoría: [Modelar los datos](../teoria/04_modelar.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V05.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V05 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Ventas totales 2025 | $37.646.760.978 (≈ $37.646,8 millones) |
    | Tienda con más ventas | T02 · Belén · $3.738,0 millones |
    | Filas de fVentas | 4.371 |

### Paso 6 · V06 · Calcule un KPI, un KRI y un KCI

**Prediga primero** (anótelo en papel antes de tocar el computador): ¿cuántos días pasan en promedio entre la factura y el pago? ¿Qué porcentaje de las ventas se devuelve? ¿Qué porcentaje de pagos aprueba quien los registró?

1. **Construya en Power BI.** Escriba un KPI, un KRI y un KCI como medidas con nombre. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V06](../casos/verificacion_aurora.md#v06--calcule-un-kpi-un-kri-y-un-kci). Use fPagos y fVentas. **Visual:** Tres tarjetas, una por indicador.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V06. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=8) esta es la fase 8 de 15. Si quiere repasar el porqué, lea la teoría: [Medir: la capa semántica](../teoria/05_medir_capa_semantica.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V06.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V06 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | KPI · días de factura a pago | 16,2 |
    | KRI · devoluciones sobre ventas | 0,82% |
    | KCI · pagos con el mismo usuario | 1,00% (18 de 1.808) |

## Si algo sale mal

| Verificación | Síntoma | Causa probable y qué hacer |
|---|---|---|
| V01 | La cifra no coincide con la esperada | Revise que el separador y la codificación del CSV sean los correctos (UTF-8, coma). Una fila de más suele ser el encabezado leído como dato. |
| V02 | Si le quedan 6 ciudades | falta uno de los dos reemplazos (con tilde). Si los NIT distintos son 47, no quitó puntos y guiones antes de contar. |
| V03 | Si la suma de día no hábil da más de 14 | revise que `fecha_aprobacion` sea tipo Fecha y que el primer día sea el lunes (`Day.Monday`). |
| V04 | Si la tarjeta da 30 | el segmentador de tienda no filtra fVentas: revise la relación dTiendas → fVentas. Si da 0, no filtró la tienda T07. |
| V05 | Si el total es mayor | hay una relación mal creada que duplica filas. Si falta una tienda, revise que id_tienda tenga el mismo tipo de dato en las dos tablas. |
| V06 | Si el KCI no da 18 pagos | falta la columna `mismo_usuario` de la verificación V03. Si los días dan otro valor, revise que las dos fechas sean tipo Fecha. |

## Lo que aprendió

- Lo primero que se verifica en un dato es el conteo: si no coincide con la fuente, nada de lo demás sirve.
- La limpieza queda escrita en pasos que se repiten, y el dato original no se toca. El NIT repetido no se borra: se confirma con compras.
- Los días que faltan no aparecen en la tabla de ventas: solo se ven contra un calendario completo. 4.380 − 4.371 = 9.
- El modelo responde lo que su granularidad permite: una fila por tienda y día. «Por cliente» no se puede, y eso se dice.
- Un indicador es una medida con nombre, fórmula y dueño. Los tres se calculan igual: con una medida DAX que se pueda auditar.

## Lo que viene

En el [módulo 02](02_calidad_modelo.md) usará estas columnas y este modelo para dar una definición única de «el pago del mes» y medir la calidad del maestro.

## Ahora hágalo usted en COAGUA

Su equipo hace con COAGUA lo mismo que hizo aquí con Aurora: contar las filas de cada tabla, perfilar con todo el conjunto de datos, construir columnas de control propias y justificar cada una.

- Taller de ETL: [práctica 01 · ETL con Power Query](../practicas-powerbi/01_power_query/README.md).
- Diagnóstico y plan de datos: [actividades de la unidad 1](../unidad-1/actividades.md).

!!! note "Sin respuestas"
    COAGUA es el caso de su equipo: aquí no hay cifras ni soluciones suyas. Lo que aprendió con Aurora es el método, y sus hallazgos no se trasladan a COAGUA.
