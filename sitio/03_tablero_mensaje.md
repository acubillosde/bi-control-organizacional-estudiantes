# Módulo 03 · U3 · Del tablero al mensaje

<div class="metadatos" markdown="1">
<p markdown="1"><strong>⏱️ Tiempo</strong> 19 minutos (V10 a V12)</p>
<p markdown="1"><strong>📍 Dónde</strong>Power BI (visuales y medidas de texto) y Python</p>
<p markdown="1"><strong>🧰 Herramientas</strong>Power BI Desktop, el cuaderno `verificacion_aurora.ipynb`</p>
<p markdown="1"><strong>📅 Agenda</strong>Sábado 2, bloques B3 y B4 (U3): principios de visualización sobre los tableros de Aurora, laboratorio L2 (parte 2, «clínica del mal tablero»), storytelling y pitch de 3 minutos. Evidencia: `.pbix` del L2 y retroalimentación cruzada</p>
</div>

<div class="ruta" markdown="1">
![Ruta del módulo 03: de los datos a la decisión, con las etapas de este módulo resaltadas](../assets/ruta_03.svg)
</div>

Un buen tablero no muestra datos: afirma algo y deja ver la evidencia. Con Aurora verá por qué una torta de doce porciones no sirve y cómo un titular puede mentir sin querer.

## Al terminar usted va a…

- Elegir entre torta y barras según lo que el lector debe comparar.
- Resaltar lo que importa con color de acento y gris para el contexto.
- Escribir un titular dinámico que cambie de mensaje cuando cambian los datos.

## Conceptos de este módulo

| Concepto | Qué es, en una frase | Una analogía | Para leer más |
|---|---|---|---|
| **Atributo preatento** | Lo que el ojo detecta sin esfuerzo: color, longitud, posición. | Encontrar la naranja entre limones sin buscar. | [Unidad 3](../unidad-3/README.md) |
| **Relación dato-tinta** | Cuanta más tinta decorativa, menos se lee el dato. | Un texto subrayado entero ya no destaca nada. | [Práctica 04](../practicas-powerbi/04_dashboards/README.md) |
| **Titular conclusivo** | Una frase que afirma lo que muestra el gráfico, con la cifra. | El titular de un periódico, no el nombre de la sección. | [Verificación V12](../casos/verificacion_aurora.md#v12--haga-un-titular-dinámico-y-póngalo-a-prueba) |
| **Color con significado** | Gris para el contexto, un acento para lo que requiere atención. | Un marcador amarillo en una hoja: solo la línea clave. | [Verificación V11](../casos/verificacion_aurora.md#v11--resalte-las-devoluciones-de-t03-frente-al-resto) |

## Teoría de este módulo

Si quiere entender el porqué antes o después de construir:

- [Comunicar: visualización y mensaje](../teoria/06_comunicar.md): Un tablero no muestra datos: afirma algo y deja ver la evidencia.

## Antes de empezar

- [ ] Terminó el [módulo 02](02_calidad_modelo.md).
- [ ] Tiene a mano las seis tablas y las medidas de ventas de Aurora (`fVentas`, `dTiendas`).

## Pasos

### Paso 1 · V10 · Haga la torta y compárela con barras

**Prediga primero** (anótelo en papel antes de tocar el computador): Con una torta de ventas por tienda, ¿puede decir cuál vende más y por cuánto? Pruébelo.

1. **Construya en Power BI.** Haga la torta de ventas por tienda y compárela con las barras ordenadas. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V10](../casos/verificacion_aurora.md#v10--haga-la-torta-y-compárela-con-barras). Use fVentas y dTiendas. **Visual:** Gráfico circular y gráfico de barras, uno al lado del otro.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V10. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=9) esta es la fase 9 de 15. Si quiere repasar el porqué, lea la teoría: [Comunicar: visualización y mensaje](../teoria/06_comunicar.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V10.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V10 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Tienda con más ventas | T02 · Belén |
    | Participación de las dos primeras en la torta | 9,9% y 9,9% |
    | Diferencia entre las dos primeras | $20,4 millones |

### Paso 2 · V11 · Resalte las devoluciones de T03 frente al resto

**Prediga primero** (anótelo en papel antes de tocar el computador): ¿En qué mes devolvió T03 mucho más que el resto de tiendas? ¿Cuánto fue?

1. **Construya en Power BI.** Resalte una sola serie en color y deje el resto en gris, con una línea de umbral. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V11](../casos/verificacion_aurora.md#v11--resalte-las-devoluciones-de-t03-frente-al-resto). Use fVentas, dTiendas y dCalendario. **Visual:** Gráfico de líneas por mes con tres líneas: T03, resto y umbral.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V11. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=9) esta es la fase 9 de 15. Si quiere repasar el porqué, lea la teoría: [Comunicar: visualización y mensaje](../teoria/06_comunicar.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V11.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V11 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Mes del pico | Septiembre |
    | T03 en septiembre | 4,17% |
    | Resto de tiendas en septiembre | 0,80% |
    | T03 en los demás meses | entre 0,7% y 0,9% |

### Paso 3 · V12 · Haga un titular dinámico y póngalo a prueba

**Prediga primero** (anótelo en papel antes de tocar el computador): Si el titular dice «T03 devolvió X% de sus ventas», ¿qué dirá en enero? ¿Sigue siendo un buen titular?

1. **Construya en Power BI.** Escriba un titular dinámico y póngalo a prueba en un mes en que no pasa nada. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V12](../casos/verificacion_aurora.md#v12--haga-un-titular-dinámico-y-póngalo-a-prueba). Use fVentas, dTiendas y dCalendario. **Visual:** Tarjeta de texto con segmentador de mes.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V12. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=10) esta es la fase 10 de 15. Si quiere repasar el porqué, lea la teoría: [Comunicar: visualización y mensaje](../teoria/06_comunicar.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V12.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V12 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Titular en septiembre | T03 devolvió 4,2% de sus ventas; el resto de tiendas, 0,8% |
    | Titular en enero | T03 devolvió 0,8% de sus ventas; el resto de tiendas, 0,8%  (dice lo mismo cuando no pasa nada) |
    | Titular mejorado en septiembre | Alerta: T03 devolvió 4,2% de sus ventas, 5 veces el resto |

## Si algo sale mal

| Verificación | Síntoma | Causa probable y qué hacer |
|---|---|---|
| V10 | Si ve una diferencia clara en la torta | mire las etiquetas: dos porcentajes casi iguales no se distinguen por el área. |
| V11 | Si la línea de T03 sale plana | el filtro de tienda no aplica: revise la relación dTiendas → fVentas y que `Devolucion pct` esté bien definida (V06). |
| V12 | Si su Power BI muestra «4.2%» con punto | es la configuración regional: el texto es el mismo. Si el titular no cambia con el mes, falta la relación con dCalendario. |

## Lo que aprendió

- Con doce porciones nadie compara áreas parecidas. Las barras ordenadas responden la pregunta; la torta solo decora.
- Una línea resaltada, el resto en gris y un umbral: el gráfico dice qué mirar. Muestra una señal; la causa se investiga.
- Un titular dinámico no puede cambiar solo el número: tiene que cambiar el mensaje. Si no hay alerta, no debe gritar.

## Lo que viene

En el [módulo 04](04_pruebas_forenses.md) pasará de mostrar datos a buscar anomalías: Benford, duplicados, pagos pegados a un límite, segregación y cuentas compartidas.

## Ahora hágalo usted en COAGUA

Su equipo construye el tablero de COAGUA con un titular que concluye en cada página, color con significado y un guion de contexto, hallazgo, implicación y recomendación.

- Principios y lista de verificación: [práctica 04 · Dashboards y storytelling](../practicas-powerbi/04_dashboards/README.md).
- Taller de rediseño y guion de storytelling: [actividades de la unidad 3](../unidad-3/actividades.md).

!!! note "Sin respuestas"
    COAGUA es el caso de su equipo: aquí no hay cifras ni soluciones suyas. Lo que aprendió con Aurora es el método, y sus hallazgos no se trasladan a COAGUA.
