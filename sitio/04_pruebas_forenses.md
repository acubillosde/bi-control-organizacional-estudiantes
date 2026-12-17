# Módulo 04 · U4 · Pruebas forenses

<div class="metadatos" markdown="1">
<p markdown="1"><strong>⏱️ Tiempo</strong> 34 minutos (V13 a V17)</p>
<p markdown="1"><strong>📍 Dónde</strong>Power BI (DAX) y Python</p>
<p markdown="1"><strong>🧰 Herramientas</strong>Power BI Desktop, el cuaderno `verificacion_aurora.ipynb`</p>
<p markdown="1"><strong>📅 Agenda</strong>Sábado 3, bloques B1 y B2 (U4): Benford sobre los pagos de Aurora, duplicados, fraccionamiento y segregación (ejercicio en equipos) y laboratorio L3. Evidencia: ejercicio en equipos y `.pbix` del L3</p>
</div>

<div class="ruta" markdown="1">
![Ruta del módulo 04: de los datos a la decisión, con las etapas de este módulo resaltadas](../assets/ruta_04.svg)
</div>

Cada prueba produce una **señal**, no una conclusión. Este módulo enseña a encontrarlas y, sobre todo, a decir cuánto vale cada una y qué evidencia falta.

## Al terminar usted va a…

- Aplicar la ley de Benford y leer la MAD sin concluir fraude.
- Contar duplicados exactos y aproximados, y explicar la diferencia.
- Encontrar un patrón de pagos pegados a un límite y quién los aprobó.
- Medir el valor y la concentración de una señal de control.
- Cruzar fuentes (proveedores y nómina) tratando los datos personales con cuidado.

## Conceptos de este módulo

| Concepto | Qué es, en una frase | Una analogía | Para leer más |
|---|---|---|---|
| **Ley de Benford** | En muchas cifras financieras el primer dígito es 1 cerca del 30 % de las veces y 9 menos del 5 %. | En una biblioteca hay más libros que empiezan por la A que por la X. | [Nota 7](../lecturas/notas_conceptuales/07_ley_de_benford.md) |
| **MAD** | La desviación media entre lo observado y lo esperado; no depende del tamaño del conjunto. | El promedio de cuánto se aparta cada barra de su meta. | [Nota 7](../lecturas/notas_conceptuales/07_ley_de_benford.md) |
| **Duplicado exacto y aproximado** | Exacto repite proveedor, factura y valor tal cual; aproximado lo repite tras normalizar la factura. | Dos fotocopias frente a una fotocopia con el sello corrido. | [Verificación V14](../casos/verificacion_aurora.md#v14--cuente-duplicados-exactos-y-aproximados) |
| **Fraccionamiento** | Partir una compra en varias para quedar bajo un límite de aprobación. | Pagar en cuotas de 9.999 para no pasar de 10.000. | [Verificación V15](../casos/verificacion_aurora.md#v15--busque-pagos-pegados-al-límite-de-aprobación) |
| **Segregación de funciones** | Que quien registra una operación no sea quien la aprueba. | Quien cuenta el dinero no es quien firma el cheque. | [Verificación V16](../casos/verificacion_aurora.md#v16--mida-el-valor-y-la-concentración-de-las-dos-señales) |
| **Falso positivo** | Una alerta que resulta ser un caso legítimo. | La alarma de humo que suena con la tostada. | [Glosario](../lecturas/notas_conceptuales/glosario.md) |

## Teoría de este módulo

Si quiere entender el porqué antes o después de construir:

- [Detectar: analítica forense y control interno](../teoria/07_detectar.md): Buscar señales de riesgo en los datos y decir con honestidad cuánto valen.

## Antes de empezar

- [ ] Terminó el [módulo 03](03_tablero_mensaje.md).
- [ ] Leyó la [nota 7 · Ley de Benford](../lecturas/notas_conceptuales/07_ley_de_benford.md) (15 minutos).
- [ ] Tiene la columna `factura_normalizada` y `es_duplicado` de V03 y V07 creadas.

## Pasos

### Paso 1 · V13 · Pruebe Benford sobre el valor de los pagos

**Prediga primero** (anótelo en papel antes de tocar el computador): ¿Con qué frecuencia cree que el valor de un pago empieza por 1? Prediga el porcentaje para todos los pagos y para el usuario aur006.

1. **Construya en Power BI.** Mida la distribución del primer dígito del valor de los pagos, en conjunto y por usuario. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V13](../casos/verificacion_aurora.md#v13--pruebe-benford-sobre-el-valor-de-los-pagos). Use fPagos. **Visual:** Columnas por primer dígito, con el esperado como línea y un segmentador de usuario.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V13. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=11) esta es la fase 11 de 15. Si quiere repasar el porqué, lea la teoría: [Detectar: analítica forense y control interno](../teoria/07_detectar.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V13.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V13 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Esperado para el dígito 1 | 30,1% |
    | Todos los pagos, dígito 1 | 27,7% |
    | Resto de usuarios, dígito 1 | 30,6% |
    | aur006 (290 pagos), dígito 1 | 12,1% |

### Paso 2 · V14 · Cuente duplicados exactos y aproximados

**Prediga primero** (anótelo en papel antes de tocar el computador): ¿Cuántos pagos están repetidos con mismo proveedor, factura y valor? ¿Y cuántos más aparecen si se normaliza el número de factura?

1. **Construya en Power BI.** Cuente duplicados exactos y aproximados con la factura normalizada. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V14](../casos/verificacion_aurora.md#v14--cuente-duplicados-exactos-y-aproximados). Use fPagos. **Visual:** Tres tarjetas.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V14. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=12) esta es la fase 12 de 15. Si quiere repasar el porqué, lea la teoría: [Detectar: analítica forense y control interno](../teoria/07_detectar.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V14.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V14 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Duplicados exactos | 10 |
    | Duplicados con la factura normalizada | 16 |
    | Duplicados aproximados | 6 |

### Paso 3 · V15 · Busque pagos pegados al límite de aprobación

**Prediga primero** (anótelo en papel antes de tocar el computador): El jefe de compras aprueba hasta $8 millones. ¿Cuántos pagos del año caen entre el 95% y el 100% del límite? ¿Y cuántos son del mismo proveedor en agosto?

1. **Construya en Power BI.** Busque pagos entre el 95 % y el 100 % del límite de aprobación. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V15](../casos/verificacion_aurora.md#v15--busque-pagos-pegados-al-límite-de-aprobación). Use fPagos y dCalendario. **Visual:** Tarjeta y matriz por proveedor, con segmentador de mes.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V15. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=13) esta es la fase 13 de 15. Si quiere repasar el porqué, lea la teoría: [Detectar: analítica forense y control interno](../teoria/07_detectar.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V15.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V15 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Pagos entre 95% y 100% del límite (año) | 34  ← alertas de la regla sola |
    | Proveedor que más concentra | P017 con 8 pagos |
    | P017 en agosto | 7 pagos entre $7,66 y $7,99 millones |
    | Aprobador de esos pagos | el jefe de compras |

### Paso 4 · V16 · Mida el valor y la concentración de las dos señales

**Prediga primero** (anótelo en papel antes de tocar el computador): Los pagos aprobados por quien los registró: ¿de cuántos usuarios son y cuánto valen? Y los de fin de semana: ¿sábado o domingo?

1. **Construya en Power BI.** Mida el valor y la concentración de la segregación de funciones y de los pagos en día no hábil. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V16](../casos/verificacion_aurora.md#v16--mida-el-valor-y-la-concentración-de-las-dos-señales). Use fPagos. **Visual:** Dos tarjetas y una matriz por día de la semana.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V16. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=14) esta es la fase 14 de 15. Si quiere repasar el porqué, lea la teoría: [Detectar: analítica forense y control interno](../teoria/07_detectar.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V16.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V16 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Pagos registrados y aprobados por la misma persona | 18 · $81,9 millones |
    | Usuarios que lo hacen | 1 (aur004) |
    | Pagos aprobados en día no hábil | 14: 10 sábados y 4 domingos |
    | Valor de los pagos de fin de semana | $111,0 millones |

### Paso 5 · V17 · Cruce cuentas bancarias de proveedores y de nómina

**Prediga primero** (anótelo en papel antes de tocar el computador): ¿Cuántos proveedores comparten cuenta bancaria con la nómina de un empleado? ¿Qué patrón tienen sus pagos?

1. **Construya en Power BI.** Cruce las cuentas bancarias de los proveedores con las de nómina. Los pasos exactos, las medidas DAX y el código de Power Query están en la [verificación V17](../casos/verificacion_aurora.md#v17--cruce-cuentas-bancarias-de-proveedores-y-de-nómina). Use dProveedores, dEmpleados y fPagos. **Visual:** Tarjeta y tabla de pagos del proveedor señalado.
2. **Contraste con Python.** Abra el [cuaderno de verificaciones](../casos/verificacion_aurora.ipynb) y ejecute la celda de V17. Son dos herramientas independientes: si coinciden, la cifra es confiable.
3. **Compare** con lo que predijo y con el resultado esperado de abajo.

En el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html?fase=15) esta es la fase 15 de 15. Si quiere repasar el porqué, lea la teoría: [Detectar: analítica forense y control interno](../teoria/07_detectar.md).

<div class="checkpoint" markdown="1">
✅ **Checkpoint V17.** Power BI y Python dan el mismo valor, y usted sabe explicar en una frase por qué da ese valor y no el que predijo.
</div>

??? success "Resultado esperado de V17 (ábralo solo después de intentarlo)"
    Las cifras salen de `datos/demo_aurora/` y de la sección «Valores esperados» de la [guía](../casos/verificacion_aurora.md#valores-esperados).

    | Qué | Valor |
    |---|---|
    | Proveedores que comparten cuenta con nómina | 1 (P046) |
    | Pagos a ese proveedor | 5 · $34,4 millones |
    | Proveedor creado | 2025-05-05 |
    | Primer pago aprobado | 2025-05-09 |
    | Último pago aprobado | 2025-06-16 |
    | Quién registró los pagos | un solo usuario (aur003), todos por debajo de $8 millones |

## Si algo sale mal

| Verificación | Síntoma | Causa probable y qué hacer |
|---|---|---|
| V13 | Si todos los porcentajes dan 11 | 1%, el denominador no quita el filtro del dígito: revise `ALLSELECTED`. Si el eje sale en orden raro, ordénelo por `primer_digito`. |
| V14 | Si los aproximados dan 0 | `clave` está usando `numero_factura` en lugar de `factura_normalizada`. Si los exactos dan 20, contó los dos pagos de cada par. |
| V15 | Si le da más de 34 | usó un umbral menor al 95%. Si P017 no sale primero, la matriz no está ordenada por la medida. |
| V16 | Si la matriz de día no hábil queda vacía | relacione `fecha_aprobacion` con `dCalendario[fecha]` como relación activa (V07). |
| V17 | Si le da 0 | las dos columnas de cuenta tienen tipos distintos (una texto y otra número): conviértalas al mismo tipo. Si da más de 1, la columna no se está filtrando por el valor exacto. |

## Lo que aprendió

- En conjunto parece normal; por usuario, uno se sale. Benford orienta dónde mirar y no prueba nada: se pide el soporte.
- Una regla sin normalizar deja pasar parte del problema. Y marca de más si hay entregas parciales legítimas: cada alerta pide su soporte.
- La regla sola da 34 alertas; el patrón está en un proveedor y en una ventana corta. Una alerta no es un hallazgo.
- Son controles preventivos que el sistema debería impedir: el hallazgo también es del sistema, no solo de una persona. Se usan identificadores, no nombres.
- Una coincidencia de cuenta es una señal fuerte, y aun así se confirma antes de afirmar un conflicto de interés. Es un dato personal.

## Lo que viene

En el [módulo 05](05_detectar_a_prevenir.md) verá cómo la misma Aurora, en una base de datos con reglas y permisos, impide que algunos de estos hallazgos se repitan.

## Ahora hágalo usted en COAGUA

Su equipo aplica las mismas pruebas a los pagos de COAGUA, segmenta por usuario, distingue señal de evidencia y diseña una regla propia con su umbral.

- Benford, duplicados y reglas en DAX: [práctica 03 · DAX](../practicas-powerbi/03_dax/README.md).
- Taller de analítica forense en Power BI: [actividades de la unidad 4](../unidad-4/actividades.md).

!!! note "Sin respuestas"
    COAGUA es el caso de su equipo: aquí no hay cifras ni soluciones suyas. Lo que aprendió con Aurora es el método, y sus hallazgos no se trasladan a COAGUA.
