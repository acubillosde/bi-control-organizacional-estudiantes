# Guía de principio a fin para resolver el caso COAGUA

Su equipo entrega **un solo entregable**, con tres archivos:

| Archivo | Qué es |
|---|---|
| `Equipo<N>_Final.pbix` | El tablero de control interno, con 6 páginas |
| `Equipo<N>_Final.pdf` | El informe ejecutivo para el comité, con sus anexos |
| `Equipo<N>_Final.ipynb` | El cuaderno de Python con la validación independiente de sus cifras: controles, Benford y cartera |

Esta guía lo lleva de los datos crudos al informe final, en el orden en que se construye. Cada paso trae **qué hacer, el código de Power Query (M) o DAX cuando hace falta, cómo comprobar que quedó bien y qué errores evitar**. La guía **no dice qué anomalías hay ni cuántas**: eso lo descubre su equipo al ejecutar las pruebas y es lo que se evalúa.

**Esta guía es autocontenida:** no necesita haber hecho ningún laboratorio ni práctica antes. Todo lo que usa (código, conceptos y listas de verificación) está aquí. Solo le pedimos que lea el [enunciado](README.md) y el [caso narrativo](caso_coagua.md), que cuentan la historia de COAGUA.

> **Una regla para todos los pasos:** una alerta es una pregunta, no una acusación. Una señal no es una conclusión: para afirmar algo hace falta evidencia que otra persona pueda verificar.

## Cómo usar el código de esta guía

- El código es **un punto de partida que usted debe entender**, no para pegar sin leer. En la sustentación le preguntarán por qué una medida da lo que da.
- Si su Power BI está en español y usa **punto y coma** como separador de argumentos, cambie las comas por `;` en las fórmulas DAX.
- Use **los nombres de columnas y medidas tal como aparecen**: así el informe de todos los equipos se puede comparar.
- Después de cada bloque de código, **verifique el resultado** con la forma indicada (a mano, con pandas o con otra medida).

## Lo que necesita antes de empezar

- **Power BI Desktop** ([instalación y entorno](../recursos/instalacion.md)) y **Python con pandas** para el cuaderno que también se entrega: en Jupyter, en VS Code o en Google Colab (gratis, sin instalar nada).
- Los **9 archivos** de [`datos/integrador/`](../datos/README.md#integrador). No los modifique: todos los equipos trabajan sobre los mismos datos.
- Un **documento de equipo** donde irá guardando lo que escriba en cada paso: plan de datos, excepciones, diccionario, matriz. Con él armará los anexos al final.
- Esta carpeta de trabajo:

```
Equipo<N>/
├── datos/
│   ├── integrador/     ← los 9 CSV
│   └── resultados/     ← los 4 archivos precalculados (se reciben más adelante)
├── Equipo<N>_Final.pbix
├── Equipo<N>_Final.ipynb  ← cuaderno de Python
├── documentos/         ← plan de datos, diccionario, matriz, borrador del informe
└── capturas/           ← vista de modelo, perfilado, páginas del tablero
```

- **Reparta el trabajo**, pero todos deben entender el modelo completo: en la sustentación cualquiera puede recibir una pregunta sobre cualquier parte.

| Archivo | Filas | Qué representa una fila |
|---|---:|---|
| `pagos.csv` | 6.288 | Un pago a un proveedor |
| `proveedores.csv` | 184 | Un proveedor del maestro de terceros |
| `empleados.csv` | 60 | Un empleado y su usuario del sistema |
| `centros_costo.csv` | 12 | Un centro de costo |
| `presupuesto.csv` | 144 | El presupuesto de un centro de costo en un mes |
| `creditos.csv` | 3.200 | Un crédito agropecuario |
| `limites_aprobacion.csv` | 5 | Cuánto puede aprobar un cargo |
| `politica_lineas_credito.csv` | 7 | Tope y rango de tasa de una línea de crédito |
| `festivos.csv` | 89 | Un festivo de Colombia (2022–2026) |

---

## El cuaderno de Python (`.ipynb`)

**Para qué sirve.** Power BI calcula sus indicadores; el cuaderno los **vuelve a calcular con otra herramienta** y los compara. Si las dos cifras coinciden, usted puede confiar en el modelo; si no, hay un error por encontrar. Además, el cuaderno es una prueba **reproducible**: quien lo ejecute obtiene sus mismos números.

**Cómo crearlo.**
- *Google Colab:* entre a colab.research.google.com → **Cuaderno nuevo**. En el panel de archivos (icono de carpeta) arrastre su carpeta `datos` completa. Al terminar: *Archivo → Descargar → Descargar .ipynb*.
- *Jupyter o VS Code:* cree `Equipo<N>_Final.ipynb` en la carpeta de trabajo, junto a `datos/`.

**Reglas del cuaderno** (se revisan al calificar):
- Debe ejecutarse **de principio a fin sin errores** (*Reiniciar y ejecutar todo*), con rutas relativas como `datos/integrador/`.
- Debe entregarse **con los resultados visibles** (guarde el archivo después de ejecutarlo).
- Cada sección empieza con una celda de texto que dice **qué se calcula y por qué**, y termina con una celda de texto con la **conclusión en una frase**.
- No contiene credenciales ni rutas personales.

Se construye por secciones, a medida que avanza la guía. Las celdas de abajo son el punto de partida de cada sección; **léalas y entiéndalas**, porque en la sustentación le preguntarán por ellas.

### Sección 1 · Carga y cifra de control

La **cifra de control** es el número de filas y el valor total de los pagos. Más adelante la comparará con Power BI.

```python
import pandas as pd
import numpy as np

RUTA = "datos/integrador/"
pagos = pd.read_csv(RUTA + "pagos.csv", dtype=str)
prov  = pd.read_csv(RUTA + "proveedores.csv", dtype=str)
emp   = pd.read_csv(RUTA + "empleados.csv", dtype=str)
lim   = pd.read_csv(RUTA + "limites_aprobacion.csv")
fest  = pd.read_csv(RUTA + "festivos.csv")
cred  = pd.read_csv(RUTA + "creditos.csv")
pol   = pd.read_csv(RUTA + "politica_lineas_credito.csv")

pagos["valor"] = pagos["valor"].astype(int)
for c in ["fecha_factura", "fecha_registro", "fecha_aprobacion", "fecha_pago"]:
    pagos[c] = pd.to_datetime(pagos[c])

print("Filas:", len(pagos), "| Valor total:", pagos["valor"].sum())   # su cifra de control
```

Anote esas dos cifras: las usará en los pasos 2 y 5. (`dtype=str` evita que los identificadores y las cuentas pierdan ceros iniciales.)

### Sección 2 · Controles de pagos

Esta sección reproduce en pandas los controles que en Power BI son columnas y medidas (pasos 3 y 6). Cada línea del cuaderno equivale a una columna de control.

```python
pagos["factura_normalizada"] = pagos["numero_factura"].str.upper().str.replace(r"[^A-Z0-9]", "", regex=True)
pagos["primer_digito"] = pagos["valor"].astype(str).str[0].astype(int)
pagos["mismo_usuario"] = pagos["usuario_registra"] == pagos["usuario_aprueba"]

cargo  = emp.set_index("usuario_sistema")["cargo"]
limite = lim.set_index("cargo")["limite_aprobacion"]
pagos["limite_aprobador"] = pagos["usuario_aprueba"].map(cargo).map(limite)
pagos["sobre_limite"] = pagos["valor"] > pagos["limite_aprobador"]

pagos["monto_redondo"] = pagos["valor"] % 1_000_000 == 0

festivos = set(pd.to_datetime(fest["fecha"]))
pagos["dia_no_habil"] = (pagos["fecha_pago"].dt.dayofweek >= 5) | pagos["fecha_pago"].isin(festivos)
pagos["antes_aprobacion"] = pagos["fecha_pago"] < pagos["fecha_aprobacion"]

claves = ["id_proveedor", "factura_normalizada", "valor"]
pagos["en_grupo_duplicado"] = pagos.groupby(claves)["id_pago"].transform("size") > 1

prov["cuenta_de_empleado"] = prov["cuenta_bancaria"].isin(set(emp["cuenta_bancaria"]))
pagos = pagos.merge(prov[["id_proveedor", "cuenta_de_empleado"]], on="id_proveedor", how="left")
assert len(pagos) == 6288          # el merge no debe duplicar filas

grupos = pagos.groupby(claves).size().reset_index(name="n")
valor_duplicado = ((grupos["n"] - 1) * grupos["valor"]).sum()   # solo lo que sobra de cada grupo

resumen_pagos = pd.Series({
    "Pagos sin segregación": pagos["mismo_usuario"].sum(),
    "Pagos sobre límite de aprobación": pagos["sobre_limite"].sum(),
    "Pagos en día no hábil": pagos["dia_no_habil"].sum(),
    "Pagos antes de aprobación": pagos["antes_aprobacion"].sum(),
    "Pagos en grupos duplicados": pagos["en_grupo_duplicado"].sum(),
    "Valor potencialmente duplicado": valor_duplicado,
    "Pagos a proveedores con cuenta de empleado": pagos["cuenta_de_empleado"].sum(),
    "Pagos con monto redondo": pagos["monto_redondo"].sum(),
})
resumen_pagos
```

Después, en esta misma sección, agregue **el conteo de cada regla de calidad del paso 1** y de **sus columnas de control propias** (paso 3).

### Sección 3 · Benford, global y por usuario

```python
esperado = pd.Series({d: np.log10(1 + 1 / d) for d in range(1, 10)})

def mad(digitos):
    observado = digitos.value_counts(normalize=True).reindex(range(1, 10), fill_value=0)
    return (observado - esperado).abs().mean()

mad_global = mad(pagos["primer_digito"])
por_usuario = (pagos.groupby("usuario_registra")["primer_digito"]
                    .agg(n="size", MAD=mad).reset_index()
                    .sort_values("MAD", ascending=False))
print("MAD global:", round(mad_global, 4))
por_usuario.head(10)
```

Complete la sección con **una gráfica** (observado frente a esperado) para el conjunto completo y para el usuario que usted considere. Escriba qué usuarios se desvían, **con cuántos registros** y por qué esa desviación no es concluyente por sí sola (observe la columna `n`).

### Sección 4 · Comparación con `alertas_pagos.csv` y regla propia

Cuando el docente le entregue los resultados precalculados (paso 9), compare sus pruebas con las del archivo:

```python
alertas = pd.read_csv("datos/resultados/alertas_pagos.csv")
mias = {
    "Segregación de funciones": pagos["mismo_usuario"],
    "Aprobación sobre el límite": pagos["sobre_limite"],
    "Pago en día no hábil": pagos["dia_no_habil"],
    "Pago antes de aprobación": pagos["antes_aprobacion"],
}
filas = []
for prueba, marca in mias.items():
    propios = set(pagos.loc[marca, "id_pago"])
    archivo = set(alertas.loc[alertas["prueba"] == prueba, "id_pago"])
    filas.append((prueba, len(propios), len(archivo), len(propios & archivo)))
pd.DataFrame(filas, columns=["prueba", "pagos propios", "pagos del archivo", "en común"])
```

Aquí también va **su regla propia** (paso 9.4) programada en pandas, con su conteo, y la lista de pagos que marca. Para las pruebas del archivo que usted no reprodujo (revise los nombres de `alertas["prueba"].unique()`), explique en una celda de texto qué mide cada una.

### Sección 5 · Cartera

```python
cred["dias_mora"] = cred["dias_mora"].astype(int)

# Política ficticia: A 0-30 días, B 31-60, C 61-90, D 91-180, E más de 180
esperada = pd.cut(cred["dias_mora"], [-1, 30, 60, 90, 180, np.inf], labels=list("ABCDE")).astype(str)
inconsistentes = (esperada != cred["calificacion"]).sum()

m = cred.merge(pol, on="linea")
fuera_de_politica = ((m["monto_desembolsado"] > m["monto_maximo"]) |
                     (m["tasa_ea"] < m["tasa_min_ea"]) | (m["tasa_ea"] > m["tasa_max_ea"])).sum()

saldo = cred["saldo_capital"].sum()
cartera_vencida = cred.loc[cred["dias_mora"] > 30, "saldo_capital"].sum() / saldo
top10 = cred.groupby("id_cliente")["saldo_capital"].sum().nlargest(10).sum() / saldo

resumen_cartera = pd.Series({
    "Créditos con calificación inconsistente": inconsistentes,
    "Créditos fuera de política": fuera_de_politica,
    "Indicador de cartera vencida": cartera_vencida,
    "Concentración top 10 clientes": top10,
})
resumen_cartera
```

### Sección 6 · Cuadre con Power BI

Al final, una tabla que pone lado a lado lo que calculó en Python y lo que muestra su tablero:

```python
cuadre = pd.DataFrame({
    "indicador": ["N° pagos", "Total pagado", "Pagos sin segregación", "Pagos sobre límite de aprobación",
                  "Pagos en día no hábil", "Pagos en grupos duplicados", "Indicador de cartera vencida"],
    "python":    [len(pagos), pagos["valor"].sum(), resumen_pagos["Pagos sin segregación"],
                  resumen_pagos["Pagos sobre límite de aprobación"], resumen_pagos["Pagos en día no hábil"],
                  resumen_pagos["Pagos en grupos duplicados"], cartera_vencida],
    "power_bi":  [None] * 7,          # escriba aquí lo que muestra su tablero
})
cuadre["coincide"] = cuadre["python"].round(4) == cuadre["power_bi"]
cuadre
```

Cambie `[None] * 7` por los valores de su tablero, y **agregue una fila por cada medida** que quiera verificar. Si alguna fila no coincide, no entregue: encuentre la causa.

**Cómo sabe que el cuaderno está bien:**
- [ ] Se ejecuta completo, de principio a fin, sin errores.
- [ ] La sección 6 muestra que cada indicador coincide con Power BI.
- [ ] Cada sección tiene su texto de qué se calcula y su conclusión.
- [ ] Tiene su regla propia y el conteo de sus columnas propias.

---

## Paso 1 · Defina la pregunta, la anomalía y las reglas de calidad

**Objetivo:** decidir qué va a buscar **antes** de abrir los datos, para no ajustar la pregunta a lo que encuentre.

**Haga:**
1. Escriba, en una o dos frases, qué decisión necesita tomar el comité de auditoría. Parta del [caso narrativo](caso_coagua.md): el informe de la revisoría (segregación de funciones y maestro de terceros), la denuncia sobre proveedores relacionados con funcionarios y la preocupación por la mora.
2. Defina **con sus palabras** qué es una *anomalía* para su equipo y cuál es su apetito de riesgo: ¿qué tan raro o qué tan grande debe ser algo para que lo revise un auditor?
3. Deje escritas **tres preguntas de control**, ordenadas por prioridad. Por ejemplo: «¿Cuántos pagos los registró y aprobó la misma persona?» o «¿Hay proveedores cuya cuenta bancaria es la de un empleado?».
4. Haga el **inventario de fuentes** con el [catálogo de COAGUA](madurez/coagua_fuentes.md) y el [diccionario de datos](../datos/README.md#integrador). Para cada una de las 9 tablas anote qué contiene, quién podría ser su dueño en COAGUA y qué riesgo de calidad o de control tiene.
5. Escriba **una regla de validación por cada dimensión de calidad**: completitud, unicidad, validez, consistencia, oportunidad y exactitud. Cada regla lleva:
   - un **enunciado** («toda factura tiene un proveedor que existe en el maestro»);
   - el **campo y la tabla** que revisa;
   - **cómo se medirá** («contar los pagos cuyo `id_proveedor` no está en `proveedores`»);
   - su **clasificación**: *error de calidad del dato*, *posible falla de control* o *por confirmar*.

   Ejemplos de forma (no los copie: escriba los suyos):

   | Dimensión | Enunciado de ejemplo | Cómo se mide |
   |---|---|---|
   | Completitud | Todo pago tiene fecha de aprobación | Contar vacíos en `fecha_aprobacion` |
   | Unicidad | Un proveedor tiene un solo NIT y un NIT un solo proveedor | Contar `nit` repetidos |
   | Validez | El número de factura tiene el formato estándar | Contar facturas que no cumplen el patrón |
   | Consistencia | La fecha de pago no es anterior a la de aprobación | Contar pagos con `fecha_pago < fecha_aprobacion` |
   | Oportunidad | El pago ocurre en un plazo razonable tras la factura | Distribución de días entre factura y pago |
   | Exactitud | El total de pagos del modelo coincide con el del archivo fuente | Comparar con la cifra de control |

**Cómo sabe que está bien:** tiene al menos 6 reglas (una por dimensión) y cada una se puede ejecutar sobre los datos sin interpretar nada más.

**Error frecuente:** reglas vagas como «los datos deben ser correctos». Una regla sin campo ni forma de medirla no sirve. Si al ejecutar una regla da **cero** incumplimientos, eso también es un resultado: regístrelo como cero.

**Resultado:** una hoja con el plan de datos. Es la base del paso 4.

---

## Paso 2 · Construya el ETL en Power Query

**Objetivo:** cargar los datos de forma reproducible, con los tipos correctos, para que el archivo funcione en cualquier computador.

**Haga:**

1. **Cree el archivo.** Power BI Desktop → informe en blanco → guárdelo como `Equipo<N>_Final.pbix`.
2. **Cree el parámetro de ruta.** *Inicio → Transformar datos → Administrar parámetros → Nuevo*. Nombre `RutaDatos`, tipo Texto, valor la ruta de su carpeta `datos\` **terminada en `\`** (por ejemplo, `C:\Cursos\Equipo3\datos\`).
3. **Cree `fnLeerCsv`, `dFestivos` y `dCalendario`.** Cada una es una consulta en blanco (*Inicio → Nuevo origen → Consulta en blanco*): ábrala con *Editor avanzado*, borre lo que haya, pegue el código y póngale el nombre indicado en el comentario de la primera línea.

   ```m
   // fnLeerCsv  (función auxiliar: lee cualquier CSV de la carpeta de datos)
   (rutaRelativa as text) as table =>
   let
       Origen = Csv.Document(
           File.Contents(RutaDatos & rutaRelativa),
           [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
       ),
       Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars = true])
   in
       Encabezados
   ```

   ```m
   // dFestivos
   let
       Origen = fnLeerCsv("integrador\festivos.csv"),
       Tipos = Table.TransformColumnTypes(Origen, {{"fecha", type date}, {"festivo", type text}})
   in
       Tipos
   ```

   ```m
   // dCalendario  (2022-2026: la cartera tiene desembolsos desde 2022 y algunos pagos de diciembre se ejecutan en enero de 2026)
   let
       Inicio = #date(2022, 1, 1),
       Fin = #date(2026, 12, 31),
       Fechas = List.Dates(Inicio, Duration.Days(Fin - Inicio) + 1, #duration(1, 0, 0, 0)),
       Tabla = Table.FromList(Fechas, Splitter.SplitByNothing(), {"fecha"}),
       Tipo = Table.TransformColumnTypes(Tabla, {{"fecha", type date}}),
       Anio = Table.AddColumn(Tipo, "anio", each Date.Year([fecha]), Int64.Type),
       Mes = Table.AddColumn(Anio, "mes", each Date.Month([fecha]), Int64.Type),
       NombreMes = Table.AddColumn(Mes, "nombre_mes",
           each Date.ToText([fecha], [Format = "MMM", Culture = "es-CO"]), type text),
       AnioMes = Table.AddColumn(NombreMes, "anio_mes", each Date.ToText([fecha], [Format = "yyyy-MM"]), type text),
       DiaSemana = Table.AddColumn(AnioMes, "dia_semana", each Date.DayOfWeek([fecha], Day.Monday) + 1, Int64.Type),
       Festivo = Table.AddColumn(DiaSemana, "es_festivo", each List.Contains(dFestivos[fecha], [fecha]), type logical),
       Habil = Table.AddColumn(Festivo, "es_habil", each [dia_semana] <= 5 and not [es_festivo], type logical)
   in
       Habil
   ```

   `fnLeerCsv` se escribe una sola vez y todas las tablas la reutilizan. El calendario marca cada fecha como festivo y como día hábil (lunes a viernes que no es festivo): la usará para detectar pagos en día no hábil.
4. **Cree las demás consultas**, una por archivo, con el mismo patrón que `dFestivos`: leer con `fnLeerCsv` y asignar tipos. Decida si cada tabla es **hecho** o **dimensión**, nómbrela con el prefijo `f` o `d` y escriba en una línea por qué. Un **hecho** es una tabla de eventos que se suman o cuentan (un pago, un crédito, un presupuesto mensual); una **dimensión** describe por qué se corta un hecho (proveedor, empleado, centro de costo, calendario).

   Las dimensiones (cópielas cambiando el nombre de la consulta):

   ```m
   // dEmpleados
   let
       Origen = fnLeerCsv("integrador\empleados.csv"),
       Tipos = Table.TransformColumnTypes(Origen, {
           {"id_empleado", type text}, {"nombre", type text}, {"cargo", type text},
           {"area", type text}, {"usuario_sistema", type text}, {"banco", type text},
           {"cuenta_bancaria", type text}, {"fecha_ingreso", type date}}, "en-US")
   in
       Tipos
   ```

   ```m
   // dLimites
   let
       Origen = fnLeerCsv("integrador\limites_aprobacion.csv"),
       Tipos = Table.TransformColumnTypes(Origen, {{"cargo", type text}, {"limite_aprobacion", Int64.Type}}, "en-US")
   in
       Tipos
   ```

   ```m
   // dPoliticaLineas
   let
       Origen = fnLeerCsv("integrador\politica_lineas_credito.csv"),
       Tipos = Table.TransformColumnTypes(Origen, {
           {"linea", type text}, {"monto_maximo", type number},
           {"tasa_min_ea", type number}, {"tasa_max_ea", type number}}, "en-US")
   in
       Tipos
   ```

   ```m
   // dCentrosCosto
   let
       Origen = fnLeerCsv("integrador\centros_costo.csv"),
       Tipos = Table.TransformColumnTypes(Origen, {{"id_centro_costo", type text}, {"centro_costo", type text}, {"regional", type text}}, "en-US")
   in
       Tipos
   ```

   ```m
   // fPresupuesto
   let
       Origen = fnLeerCsv("integrador\presupuesto.csv"),
       Tipos = Table.TransformColumnTypes(Origen, {{"id_centro_costo", type text}, {"fecha", type date}, {"presupuesto", Int64.Type}}, "en-US")
   in
       Tipos
   ```

   `dProveedores`, `fPagos` y `fCreditos` los completa en el paso 3, porque llevan las columnas de control. Por ahora cree solo la lectura con tipos:

   ```m
   // dProveedores (lectura)
   let
       Origen = fnLeerCsv("integrador\proveedores.csv"),
       Tipos = Table.TransformColumnTypes(Origen, {
           {"id_proveedor", type text}, {"nit", type text}, {"dv", type text},
           {"razon_social", type text}, {"categoria", type text}, {"ciudad", type text},
           {"departamento", type text}, {"banco", type text}, {"cuenta_bancaria", type text},
           {"fecha_creacion", type date}, {"creado_por", type text}, {"estado", type text}}, "en-US")
   in
       Tipos
   ```

   ```m
   // fPagos (lectura)
   let
       Origen = fnLeerCsv("integrador\pagos.csv"),
       Tipos = Table.TransformColumnTypes(Origen, {
           {"id_pago", type text}, {"id_proveedor", type text}, {"numero_factura", type text},
           {"fecha_factura", type date}, {"fecha_registro", type date},
           {"fecha_aprobacion", type date}, {"fecha_pago", type date},
           {"id_centro_costo", type text}, {"valor", Int64.Type}, {"medio_pago", type text},
           {"usuario_registra", type text}, {"usuario_aprueba", type text}}, "en-US")
   in
       Tipos
   ```

   ```m
   // fCreditos (lectura)
   let
       Origen = fnLeerCsv("integrador\creditos.csv"),
       Tipos = Table.TransformColumnTypes(Origen, {
           {"id_credito", type text}, {"id_cliente", type text}, {"municipio", type text},
           {"departamento", type text}, {"linea", type text}, {"fecha_desembolso", type date},
           {"monto_desembolsado", Int64.Type}, {"saldo_capital", Int64.Type},
           {"tasa_ea", type number}, {"plazo_meses", Int64.Type}, {"garantia", type text},
           {"score_buro", Int64.Type}, {"antiguedad_cliente_anios", Int64.Type},
           {"id_asesor", type text}, {"dias_mora", Int64.Type}, {"calificacion", type text},
           {"incumplimiento_12m", Int64.Type}}, "en-US")
   in
       Tipos
   ```

   > `nit`, `cuenta_bancaria` y los identificadores van como **Texto**: son identificadores, no cantidades, y algunas cuentas empiezan en cero. El argumento `"en-US"` hace que `tasa_ea` se lea con punto decimal.

5. **Desactive la carga** (clic derecho sobre la consulta → quitar *Habilitar carga*) de `fnLeerCsv` y de `dFestivos` (la función no es una tabla y los festivos ya están dentro del calendario).
6. **Pruebe la reproducibilidad.** *Cerrar y aplicar*, guarde, copie la carpeta `datos` a otro sitio, cambie `RutaDatos` y pulse **Actualizar**. Debe cargar igual.

**Cómo sabe que está bien:**
- [ ] Los conteos coinciden con la tabla de arriba (6.288 pagos, 184 proveedores, 60 empleados, 3.200 créditos) y con su cifra de control.
- [ ] Ninguna fecha aparece como texto ni con errores.
- [ ] Las tildes se leen bien («Bogotá D.C.»). Si no, revise la codificación 65001 en `fnLeerCsv`.
- [ ] El archivo abre en otra carpeta cambiando solo `RutaDatos`.

**Si algo falla:**
- *«No se encontró el archivo»*: `RutaDatos` no termina en `\` o tiene comillas de más.
- *Fechas con error*: la configuración regional del archivo. Mantenga el argumento `"en-US"` en `Table.TransformColumnTypes`.
- *`tasa_ea` multiplicada por 10.000*: falta `"en-US"`.

**Resultado:** un `.pbix` que carga las 9 tablas y el calendario, de forma reproducible.

---

## Paso 3 · Cree las columnas de control

**Objetivo:** convertir cada riesgo en una columna que las medidas puedan contar. Cada columna se calcula en Power Query, **una vez**, y las medidas DAX solo las cuentan.

**Haga:** edite cada consulta en el *Editor avanzado* y agregue los pasos nuevos **antes** del `in`, y cambie el `in` para que devuelva el último paso.

### 3.1 Columnas de `fPagos`

Reemplace el contenido de `fPagos` por esto (parte de la lectura del paso 2):

```m
// fPagos
let
    Origen = fnLeerCsv("integrador\pagos.csv"),
    Tipos = Table.TransformColumnTypes(Origen, {
        {"id_pago", type text}, {"id_proveedor", type text}, {"numero_factura", type text},
        {"fecha_factura", type date}, {"fecha_registro", type date},
        {"fecha_aprobacion", type date}, {"fecha_pago", type date},
        {"id_centro_costo", type text}, {"valor", Int64.Type}, {"medio_pago", type text},
        {"usuario_registra", type text}, {"usuario_aprueba", type text}}, "en-US"),

    // Duplicados aproximados: mayúsculas y solo letras y dígitos (FV-123, fv-123, FV 123 -> FV123)
    FacturaNorm = Table.AddColumn(Tipos, "factura_normalizada",
        each Text.Select(Text.Upper([numero_factura]), {"A".."Z", "0".."9"}), type text),

    // Benford: primer dígito del valor
    PrimerDigito = Table.AddColumn(FacturaNorm, "primer_digito",
        each Number.FromText(Text.Start(Text.From([valor]), 1)), Int64.Type),

    // Segregación de funciones
    MismoUsuario = Table.AddColumn(PrimerDigito, "mismo_usuario",
        each [usuario_registra] = [usuario_aprueba], type logical),

    // Límite de aprobación: cargo del aprobador y su límite
    ConCargo = Table.NestedJoin(MismoUsuario, {"usuario_aprueba"}, dEmpleados, {"usuario_sistema"}, "emp", JoinKind.LeftOuter),
    CargoAprobador = Table.ExpandTableColumn(ConCargo, "emp", {"cargo"}, {"cargo_aprobador"}),
    ConLimite = Table.NestedJoin(CargoAprobador, {"cargo_aprobador"}, dLimites, {"cargo"}, "lim", JoinKind.LeftOuter),
    LimiteAprobador = Table.ExpandTableColumn(ConLimite, "lim", {"limite_aprobacion"}, {"limite_aprobador"}),
    SobreLimite = Table.AddColumn(LimiteAprobador, "sobre_limite",
        each if [limite_aprobador] = null then false else [valor] > [limite_aprobador], type logical),

    // Montos redondos: múltiplos exactos de un millón
    MontoRedondo = Table.AddColumn(SobreLimite, "monto_redondo",
        each Number.Mod([valor], 1000000) = 0, type logical)
in
    MontoRedondo
```

**Qué hace cada columna y qué control habilita:**

| Columna | Lógica | Control que habilita |
|---|---|---|
| `factura_normalizada` | Quita formato del número de factura | Duplicados aproximados |
| `primer_digito` | Primer dígito de `valor` | Ley de Benford |
| `mismo_usuario` | Quien registra es quien aprueba | Segregación de funciones |
| `limite_aprobador`, `sobre_limite` | Cargo del aprobador → su límite; ¿el valor lo supera? | Política de atribuciones |
| `monto_redondo` | `valor` múltiplo de 1.000.000 | Prueba de razonabilidad |

> **Por qué se unen `dEmpleados` y `dLimites` aquí:** el límite depende del **cargo del aprobador**. Se resuelve una vez en Power Query en lugar de relacionar tres tablas en el modelo.

### 3.2 Columna de `dProveedores`

```m
// dProveedores
let
    Origen = fnLeerCsv("integrador\proveedores.csv"),
    Tipos = Table.TransformColumnTypes(Origen, {
        {"id_proveedor", type text}, {"nit", type text}, {"dv", type text},
        {"razon_social", type text}, {"categoria", type text}, {"ciudad", type text},
        {"departamento", type text}, {"banco", type text}, {"cuenta_bancaria", type text},
        {"fecha_creacion", type date}, {"creado_por", type text}, {"estado", type text}}, "en-US"),

    // Proveedor con la cuenta bancaria de un empleado
    CuentaEmpleado = Table.AddColumn(Tipos, "cuenta_de_empleado",
        each List.Contains(dEmpleados[cuenta_bancaria], [cuenta_bancaria]), type logical)
in
    CuentaEmpleado
```

### 3.3 Columnas de `fCreditos`

```m
// fCreditos
let
    Origen = fnLeerCsv("integrador\creditos.csv"),
    Tipos = Table.TransformColumnTypes(Origen, {
        {"id_credito", type text}, {"id_cliente", type text}, {"municipio", type text},
        {"departamento", type text}, {"linea", type text}, {"fecha_desembolso", type date},
        {"monto_desembolsado", Int64.Type}, {"saldo_capital", Int64.Type},
        {"tasa_ea", type number}, {"plazo_meses", Int64.Type}, {"garantia", type text},
        {"score_buro", Int64.Type}, {"antiguedad_cliente_anios", Int64.Type},
        {"id_asesor", type text}, {"dias_mora", Int64.Type}, {"calificacion", type text},
        {"incumplimiento_12m", Int64.Type}}, "en-US"),

    // Política interna ficticia: A 0-30 días, B 31-60, C 61-90, D 91-180, E más de 180
    CalifEsperada = Table.AddColumn(Tipos, "calificacion_esperada",
        each if [dias_mora] <= 30 then "A"
             else if [dias_mora] <= 60 then "B"
             else if [dias_mora] <= 90 then "C"
             else if [dias_mora] <= 180 then "D"
             else "E", type text),

    // Topes y rangos de tasa de la política de la línea
    ConPolitica = Table.NestedJoin(CalifEsperada, {"linea"}, dPoliticaLineas, {"linea"}, "pol", JoinKind.LeftOuter),
    Politica = Table.ExpandTableColumn(ConPolitica, "pol", {"monto_maximo", "tasa_min_ea", "tasa_max_ea"}),
    FueraPolitica = Table.AddColumn(Politica, "fuera_de_politica",
        each [monto_desembolsado] > [monto_maximo] or [tasa_ea] < [tasa_min_ea] or [tasa_ea] > [tasa_max_ea], type logical)
in
    FueraPolitica
```

### 3.4 Sus columnas propias (obligatorio)

Cree **al menos 3 columnas de control propias**, que no estén en las tablas de arriba. Para cada una escriba qué riesgo cubre, en qué tabla vive y qué control habilita. Ideas para partir:
- días entre la factura y el pago (oportunidad) o entre el registro y la aprobación;
- pago a un proveedor creado pocos días antes del pago (fecha de `proveedores`);
- facturas con fecha posterior a la del registro;
- pagos cercanos al límite de aprobación del aprobador;
- créditos con saldo mayor al desembolsado, o con score bajo y monto alto.

Cree además **una consulta nueva** para un control adicional: por ejemplo, proveedores sin pagos, o proveedores creados por un usuario que también registra sus pagos.

**Cómo sabe que está bien:**
- [ ] Cada columna tiene nombre claro, lógica escrita y riesgo asociado.
- [ ] **Probó cada columna con 2 o 3 registros a mano**: dice lo mismo que usted calcularía a ojo (por ejemplo, una factura `fv-123` y otra `FV 123` dan el mismo `factura_normalizada`).
- [ ] `sobre_limite` es verdadero solo cuando el valor es mayor que `limite_aprobador`, y nunca cuando el aprobador no se encontró.
- [ ] Sus 3 columnas propias no son copia de la lista.

**Error frecuente:** comparar fechas o textos con tipos distintos (texto contra fecha) y obtener todo falso o error. Revise el tipo de cada columna con el icono de su encabezado.

**Resultado:** columnas de control justificadas y vinculadas a un riesgo.

---

## Paso 4 · Perfile los datos y registre las excepciones

**Objetivo:** medir qué tan limpios están los datos y dejar constancia de cada problema, sin esconderlo.

**Haga:**

1. **Perfile con todo el conjunto de datos.** En el Editor de Power Query: *Vista → Calidad de columna, Distribución de columnas y Perfil de columna*. Por defecto el perfilado mira solo las primeras 1.000 filas: en la barra de estado cámbielo a **«basado en todo el conjunto de datos»**.
2. **Anote el resultado** en una tabla: para las columnas clave de cada tabla, el porcentaje de válidos, errores y vacíos. Capture la pantalla.
3. **Cree `tExcepcionesCalidad`** con **las reglas del paso 1**. Una consulta por regla, todas con las mismas columnas, y luego se anexan. Patrón con tres reglas (cambie y agregue las suyas):

   ```m
   // tExcepcionesCalidad
   let
       // Validez: la factura no tiene el formato estándar FV-#####
       R1 = Table.SelectRows(fPagos, each not (Text.StartsWith([numero_factura], "FV-") and Text.Length([numero_factura]) = 8)),
       R1T = Table.FromColumns({
               List.Repeat({"Validez: formato de factura"}, Table.RowCount(R1)),
               List.Repeat({"fPagos"}, Table.RowCount(R1)),
               R1[id_pago],
               R1[numero_factura]},
               {"regla", "tabla", "id_registro", "detalle"}),

       // Consistencia: pago anterior a la aprobación
       R2 = Table.SelectRows(fPagos, each [fecha_pago] < [fecha_aprobacion]),
       R2T = Table.FromColumns({
               List.Repeat({"Consistencia: pago antes de aprobación"}, Table.RowCount(R2)),
               List.Repeat({"fPagos"}, Table.RowCount(R2)),
               R2[id_pago],
               List.Transform(R2[fecha_pago], each Date.ToText(_, "yyyy-MM-dd"))},
               {"regla", "tabla", "id_registro", "detalle"}),

       // Posible falla de control: proveedor con cuenta de empleado
       R3 = Table.SelectRows(dProveedores, each [cuenta_de_empleado]),
       R3T = Table.FromColumns({
               List.Repeat({"Control: proveedor con cuenta de empleado"}, Table.RowCount(R3)),
               List.Repeat({"dProveedores"}, Table.RowCount(R3)),
               R3[id_proveedor],
               R3[razon_social]},
               {"regla", "tabla", "id_registro", "detalle"}),

       Todas = Table.Combine({R1T, R2T, R3T}),
       Tipos = Table.TransformColumnTypes(Todas, {{"regla", type text}, {"tabla", type text}, {"id_registro", type text}, {"detalle", type text}})
   in
       Tipos
   ```

   > Una regla sin incumplimientos no genera filas en `tExcepcionesCalidad`, así que no aparece en un gráfico por regla. Anote su conteo en cero en la tabla de perfilado del punto 2, para que se vea en la página de calidad.
4. **Cuente los registros que incumplen cada regla** (una tarjeta o matriz por `regla`). Para cada una escriba una frase: ¿es un **error de calidad** (campo vacío, formato) o una **posible falla de control** (pago a un proveedor relacionado)? Si no puede decidirlo con los datos, márquela *por confirmar*.

   **Cómo armar la tabla de perfilado y la de reglas** para mostrarlas en la página 1:
   - *Perfilado:* *Inicio → Escribir datos*, una tabla `tPerfilado` con las columnas `tabla`, `columna`, `% válidos`, `% errores` y `% vacíos`, y una fila por cada columna clave que perfiló. Escriba los porcentajes que leyó en el perfil de columna.
   - *Conteo por regla:* una segunda tabla `tReglas` con `regla`, `clasificación` (error de calidad, posible falla de control o por confirmar), `registros` (el conteo, aunque sea 0) y `tratamiento` (corregir, excluir o marcar). Esta es la tabla que ve el comité.
5. **Decida el tratamiento de cada problema**: *corregir* (la corrección es obvia y verificable), *excluir* (el registro no se puede usar) o *marcar* (dejarlo, con una columna que lo señale). Anote el motivo. No borre registros en silencio.
6. **Valide con el cuaderno.** Reproduzca con pandas, en la sección 2 del cuaderno, el conteo de al menos tres reglas y compárelo con el de `tExcepcionesCalidad`. Si difieren, uno de los dos tiene un error de lógica: revíselo antes de seguir.

**Cómo sabe que está bien:**
- [ ] El perfilado es sobre todo el conjunto de datos, no sobre 1.000 filas.
- [ ] Cada regla del paso 1 tiene su conteo, aunque sea cero, y su clasificación.
- [ ] Cada problema tiene un tratamiento escrito y un motivo.
- [ ] Tres conteos coinciden con los de pandas.

**Error frecuente:** corregir todo sin registrarlo. Si «arregla» un dato que era una señal de fraude, el hallazgo desaparece. Ante la duda, **marque**, no corrija.

**Cuaderno:** agregue en la sección 2 el conteo de cada regla.

**Resultado:** `tExcepcionesCalidad` y la lista de problemas de calidad con su tratamiento (irá en el anexo D).

---

## Paso 5 · Arme el modelo estrella

**Objetivo:** que los filtros viajen bien entre las tablas y que los totales cuadren.

**Conceptos que necesita (un minuto):**
- **Modelo estrella:** los hechos (`fPagos`, `fCreditos`, `fPresupuesto`) en el centro y las dimensiones alrededor. Los filtros viajan de la dimensión al hecho: al elegir un proveedor, solo quedan sus pagos.
- **Cardinalidad «uno a varios»:** un registro de la dimensión (un proveedor) se relaciona con muchos del hecho (sus pagos). La columna del lado «uno» no puede repetirse.
- **Dirección de filtro «única»:** el filtro va solo de la dimensión al hecho. «Ambas» puede crear ambigüedad y resultados incorrectos.
- **Relación inactiva:** entre dos tablas solo una relación puede estar activa. La otra existe pero solo se usa cuando una medida la pide.

**Haga:**

1. **Desactive la detección automática de relaciones** (*Archivo → Opciones → Archivo actual → Carga de datos*), para que las relaciones las cree usted y sepa por qué existe cada una.
2. **Cargue al modelo** `fPagos`, `fCreditos`, `fPresupuesto`, `dProveedores`, `dEmpleados`, `dCentrosCosto` y `dCalendario`. `dLimites` y `dPoliticaLineas` ya se usaron en Power Query para derivar columnas: puede dejarlas sin cargar o cargarlas sin relaciones. Escriba por qué.
3. **Cree las relaciones** en la vista **Modelo**. Todas de **uno a varios**, de la dimensión al hecho, con dirección de filtro **única**:

   | De (uno) | A (varios) | Estado |
   |---|---|---|
   | `dCalendario[fecha]` | `fPagos[fecha_pago]` | **Activa** |
   | `dCalendario[fecha]` | `fPagos[fecha_aprobacion]` | **Inactiva** |
   | `dCalendario[fecha]` | `fPresupuesto[fecha]` | Activa |
   | `dProveedores[id_proveedor]` | `fPagos[id_proveedor]` | Activa |
   | `dCentrosCosto[id_centro_costo]` | `fPagos[id_centro_costo]` | Activa |
   | `dCentrosCosto[id_centro_costo]` | `fPresupuesto[id_centro_costo]` | Activa |
   | `dEmpleados[usuario_sistema]` | `fPagos[usuario_aprueba]` | Activa |

   La cartera (`fCreditos`) no se relaciona con los pagos: son procesos distintos y no tienen clave común. Por cada relación escriba **por qué** tiene esa cardinalidad y esa dirección.

   **Cómo crear una relación:** abra la vista **Modelo** (tercer icono de la barra izquierda) y arrastre la columna de la dimensión (por ejemplo, `dProveedores[id_proveedor]`) sobre la columna del hecho (`fPagos[id_proveedor]`). Con doble clic sobre la línea se abre la ventana de la relación: confirme **Cardinalidad: Uno a varios**, **Dirección del filtro cruzado: Única** y la casilla **Activar esta relación** (desmárquela solo en la inactiva; la línea queda punteada). Si Power BI propone **Varios a varios**, hay valores repetidos en el lado «uno»: no acepte, revise por qué (por ejemplo, un *merge* del paso 3 que duplicó filas).
4. **Marque `dCalendario` como tabla de fechas** (clic derecho sobre la tabla → *Marcar como tabla de fechas*, columna `fecha`).
5. **Entienda la relación inactiva:** entre dos tablas solo una relación puede estar activa. La de `fecha_pago` es la activa; la de `fecha_aprobacion` queda inactiva y solo se usa dentro de una medida con `USERELATIONSHIP` (paso 6).
6. **Compare lo pagado con lo presupuestado sin relacionar dos hechos.** `fPagos` y `fPresupuesto` no se relacionan entre sí: ambos se filtran por las dimensiones compartidas (`dCentrosCosto` y `dCalendario`).
7. **Oculte** las claves foráneas de las tablas de hechos (clic derecho → *Ocultar en la vista de informes*) y cree la tabla de medidas: *Inicio → Escribir datos*, una tabla vacía, nombre `_Medidas`, *Cargar*.
8. **Valide los totales.** En una tabla de Power BI muestre el número de pagos y el valor total, y compárelos con su cifra de control. **Si no coinciden, no avance:** revise tipos, relaciones y filas duplicadas por los *merge* del paso 3.
9. **Capture la vista de modelo** para el anexo D.

**Cómo sabe que está bien:**
- [ ] El conteo de `fPagos` es 6.288. Si es mayor, algún *merge* del paso 3 duplicó filas (la clave de la tabla de la derecha no es única).
- [ ] El total pagado coincide con su cifra de control.
- [ ] Al filtrar por un mes o un proveedor, los números cambian como espera.
- [ ] No hay relaciones «Ambas» sin justificación escrita.

**Errores frecuentes:**
- Relacionar `fPagos` con `fCreditos`: son procesos distintos y no tienen clave común.
- Usar la jerarquía automática de fechas en lugar de `dCalendario`.
- Calcular indicadores con columnas calculadas en lugar de medidas: no responden a los filtros del usuario.

**Resultado:** un modelo cuyos totales cuadran, con la captura de la vista de modelo.

---

## Paso 6 · Escriba las medidas DAX

**Objetivo:** que cada pregunta de control tenga una medida verificada. Todas van en `_Medidas`, organizadas en carpetas por tema (*Vista de modelo → seleccionar la medida → Carpeta para mostrar*): 1 Volumen, 2 Presupuesto, 3 Controles de pagos, 4 Benford, 5 Alertas, 6 Cartera y 7 Textos dinámicos.

**Cinco ideas de DAX que usa esta guía:**
- **Medida vs. columna calculada:** una *medida* se recalcula con los filtros del informe (si elige un mes, cambia); una columna calculada se fija al cargar. Los indicadores deben ser medidas.
- **`CALCULATE ( expresión, filtro )`:** calcula la expresión cambiando los filtros. Es la base de casi todo lo que sigue.
- **`DIVIDE ( a, b )`:** divide y devuelve vacío, no error, si `b` es 0. Úsela siempre en lugar de `/`.
- **Contexto de fila y filtro:** dentro de un iterador (`SUMX`, `AVERAGEX`, `ADDCOLUMNS`) cada fila se evalúa por separado. Un `CALCULATE` dentro del iterador convierte esa fila en un filtro («transición de contexto»): así se cuenta por grupo.
- **`USERELATIONSHIP`:** activa una relación inactiva solo dentro de una medida.

**Cómo crear una medida:** en la vista **Informe** o **Datos**, seleccione la tabla `_Medidas` en el panel de campos → pestaña *Herramientas de tabla* (o *Herramientas de medida*) → **Nueva medida**. Se abre la barra de fórmulas: pegue el código completo (el nombre, el signo `=` y la fórmula) y pulse **Entrar**. Si marca un error en rojo, lea el mensaje: casi siempre es una coma que debe ser punto y coma, un nombre de columna mal escrito o una tabla que no existe. Cree **una medida a la vez** y compruébela en una tarjeta antes de pasar a la siguiente. Para una **tabla calculada** (como `dDigitos`), use *Inicio → Nueva tabla*.

Las medidas de Benford, alertas y textos de alertas se escriben en los pasos 9 y 10; aquí van las de volumen, presupuesto, controles y cartera.

### 6.1 Volumen

```dax
Total pagado = SUM ( fPagos[valor] )

N° pagos = COUNTROWS ( fPagos )

Pago promedio = DIVIDE ( [Total pagado], [N° pagos] )

N° proveedores activos = DISTINCTCOUNT ( fPagos[id_proveedor] )

N° excepciones = COUNTROWS ( tExcepcionesCalidad )

Total pagado mes anterior =
CALCULATE ( [Total pagado], DATEADD ( dCalendario[fecha], -1, MONTH ) )

Var % mensual pagado =
DIVIDE ( [Total pagado] - [Total pagado mes anterior], [Total pagado mes anterior] )

Total pagado por fecha de aprobación =
CALCULATE ( [Total pagado], USERELATIONSHIP ( dCalendario[fecha], fPagos[fecha_aprobacion] ) )
```

La última usa la **relación inactiva**: cuenta cada pago en el mes en que se aprobó, no en el que se pagó. `DATEADD` funciona porque `dCalendario` está marcada como tabla de fechas.

### 6.2 Presupuesto

```dax
Presupuesto = SUM ( fPresupuesto[presupuesto] )

Ejecución presupuestal % = DIVIDE ( [Total pagado], [Presupuesto] )

Desviación presupuestal = [Total pagado] - [Presupuesto]
```

> El presupuesto existe para los 12 meses de 2025 y los pagos llegan hasta enero de 2026. Un mes sin presupuesto da `Ejecución presupuestal %` vacía: es el comportamiento correcto de `DIVIDE`, no un error. Léalo así en el informe.

### 6.3 Controles de pagos (KRI)

```dax
Pagos en día no hábil =
CALCULATE ( [N° pagos], dCalendario[es_habil] = FALSE () )

% pagos en día no hábil = DIVIDE ( [Pagos en día no hábil], [N° pagos] )

Pagos sin segregación =
CALCULATE ( [N° pagos], fPagos[mismo_usuario] = TRUE () )

% pagos sin segregación = DIVIDE ( [Pagos sin segregación], [N° pagos] )

Pagos antes de aprobación =
COUNTROWS ( FILTER ( fPagos, fPagos[fecha_pago] < fPagos[fecha_aprobacion] ) )

Pagos sobre límite de aprobación =
CALCULATE ( [N° pagos], fPagos[sobre_limite] = TRUE () )

Valor pagado sobre límite =
CALCULATE ( [Total pagado], fPagos[sobre_limite] = TRUE () )

Pagos a proveedores con cuenta de empleado =
CALCULATE ( [N° pagos], dProveedores[cuenta_de_empleado] = TRUE () )

% pagos con monto redondo =
DIVIDE ( CALCULATE ( [N° pagos], fPagos[monto_redondo] = TRUE () ), [N° pagos] )

Pagos en grupos duplicados =
SUMX (
    ADDCOLUMNS (
        SUMMARIZE ( fPagos, fPagos[id_proveedor], fPagos[factura_normalizada], fPagos[valor] ),
        "n_grupo", CALCULATE ( COUNTROWS ( fPagos ) )
    ),
    IF ( [n_grupo] > 1, [n_grupo], 0 )
)

Valor potencialmente duplicado =
SUMX (
    ADDCOLUMNS (
        SUMMARIZE ( fPagos, fPagos[id_proveedor], fPagos[factura_normalizada], fPagos[valor] ),
        "n_grupo", CALCULATE ( COUNTROWS ( fPagos ) )
    ),
    IF ( [n_grupo] > 1, ( [n_grupo] - 1 ) * fPagos[valor], 0 )
)
```

**Por qué funcionan:**
- `CALCULATE ( ..., columna = TRUE () )` cambia el filtro sobre una columna: es la forma de contar solo las filas marcadas por una columna de control, respetando los demás filtros del informe.
- `Pagos en grupos duplicados` agrupa por proveedor, factura normalizada y valor. Dentro de `ADDCOLUMNS`, `CALCULATE ( COUNTROWS ( fPagos ) )` cuenta cuántos pagos tiene **ese grupo** (transición de contexto). Un grupo con más de un pago es duplicado.
- `Valor potencialmente duplicado` suma solo lo que **sobra**: de un grupo de 2 pagos iguales se cuenta 1 (el pago que no debió repetirse), no 2.
- `Pagos antes de aprobación` usa `FILTER` porque compara **dos columnas** entre sí, y `CALCULATE` solo admite condiciones de una columna contra un valor fijo.

### 6.3b Medidas propias

Escriba **al menos 2 medidas propias**, ligadas a las columnas de control propias del paso 3. Cada una con su carpeta, nombre claro y una frase de interpretación.

### 6.4 Cartera

```dax
Saldo cartera = SUM ( fCreditos[saldo_capital] )

Saldo vencido > 30 días =
CALCULATE ( [Saldo cartera], fCreditos[dias_mora] > 30 )

Indicador de cartera vencida = DIVIDE ( [Saldo vencido > 30 días], [Saldo cartera] )

Tasa de incumplimiento 12m = AVERAGE ( fCreditos[incumplimiento_12m] )

Créditos con calificación inconsistente =
COUNTROWS ( FILTER ( fCreditos, fCreditos[calificacion] <> fCreditos[calificacion_esperada] ) )

Créditos fuera de política =
CALCULATE ( COUNTROWS ( fCreditos ), fCreditos[fuera_de_politica] = TRUE () )

Concentración top 10 clientes =
VAR Clientes =
    ADDCOLUMNS (
        VALUES ( fCreditos[id_cliente] ),
        "saldo_cliente", CALCULATE ( SUM ( fCreditos[saldo_capital] ) )
    )
VAR Top10 = TOPN ( 10, Clientes, [saldo_cliente], DESC )
RETURN
    DIVIDE ( SUMX ( Top10, [saldo_cliente] ), [Saldo cartera] )
```

`Pérdida esperada simple` se escribe en el paso 10, cuando cargue el puntaje de crédito.

### 6.5 Verificación (obligatoria)

Antes de usar una medida en un visual, **verifíquela contra otra fuente**:

| Medida | Cómo verificarla |
|---|---|
| `N° pagos`, `Total pagado` | Contra su cifra de control |
| `% pagos sin segregación` | En pandas: `(p.usuario_registra == p.usuario_aprueba).sum()` |
| `Pagos sobre límite de aprobación` | En pandas: una la tabla de pagos con empleados y límites, y compare valor con límite |
| `Pagos en día no hábil` | En pandas: día de la semana ≥ 5 o fecha en `festivos.csv` |
| `Pagos en grupos duplicados` | En pandas: `groupby(['id_proveedor','factura_normalizada','valor']).size() > 1` |
| `Indicador de cartera vencida` | En pandas: saldo con `dias_mora > 30` entre el saldo total |

Si una medida no coincide con pandas, **no concluya que una de las dos «está bien»**: encuentre el motivo (un filtro de página, una relación, un tipo).

**Errores frecuentes:**
- Una medida que **no cambia** al filtrar un mes: usted usó `ALL` sin querer o escribió una columna calculada.
- Dividir con `/` en lugar de `DIVIDE`.
- Sumar el valor de un grupo duplicado completo en lugar de lo que sobra.

**Cuaderno:** complete las secciones 2, 5 y 6; las comparaciones de la tabla de arriba se hacen allí.

**Resultado:** medidas verificadas, en `_Medidas`, organizadas por carpeta.

---

## Paso 7 · Documente los indicadores

**Objetivo:** que cada medida tenga dueño y umbral, y que el comité pueda actuar cuando se pone en rojo.

**Haga:**
1. **Diccionario de medidas**, una fila por medida (mínimo 8): nombre, fórmula, interpretación, umbral propuesto y responsable.
2. **Matriz de indicadores**, con al menos **8 indicadores** y **al menos 3 KRI** (indicadores de riesgo). Cada fila lleva:

   | Campo | Ejemplo de forma |
   |---|---|
   | Perspectiva | Pagos, Cartera, Calidad de datos |
   | Objetivo de control | Que quien registra un pago no lo apruebe |
   | Indicador | `% pagos sin segregación` |
   | Fórmula | La medida DAX |
   | Umbral verde, ámbar y rojo | Los fija su equipo y los justifica |
   | Responsable | Un cargo, no una persona |
   | Frecuencia | Mensual, semanal… |

   Ejemplo de **una** fila completa (los umbrales son ilustrativos: los suyos los fija y justifica su equipo):

   | Campo | Valor |
   |---|---|
   | Perspectiva | Pagos |
   | Objetivo de control | Que ningún pago lo registre y apruebe el mismo usuario |
   | Indicador | `% pagos sin segregación` (KRI) |
   | Fórmula | `DIVIDE ( [Pagos sin segregación], [N° pagos] )` |
   | Verde / Ámbar / Rojo | 0 % / más de 0 % hasta 0,5 % / más de 0,5 % |
   | Justificación | El control no admite excepciones: cualquier pago sin segregación debe revisarse |
   | Responsable | Jefe de Tesorería |
   | Frecuencia | Mensual |
   | Si está en rojo | Se escala al comité de auditoría en el siguiente ciclo, con la lista de pagos |

3. **Justifique cada umbral** con una frase: de dónde sale (tolerancia del control, comportamiento histórico, política). Los umbrales del caso son de una **política ficticia**, no de una norma real.
4. Para cada KRI, escriba **qué debe pasar cuando está en rojo**: a quién se escala y en qué plazo.

**Cómo sabe que está bien:**
- [ ] La matriz tiene 8 o más filas y 3 o más KRI.
- [ ] Todo umbral tiene una justificación.
- [ ] Todo indicador tiene un responsable y una frecuencia.

**Resultado:** el diccionario y la matriz (anexos B y C).

---

## Paso 8 · Construya las páginas 1 a 4 del tablero

**Objetivo:** que un miembro del comité entienda el estado del control en un minuto.

| Página | Pregunta que responde | Visuales sugeridos |
|---|---|---|
| **1 · Calidad de datos** | ¿Qué tan confiables son los datos? | Tabla de perfilado; barras de `tExcepcionesCalidad` por regla; tarjetas del total de excepciones |
| **2 · Resumen ejecutivo** | ¿Estamos dentro del apetito de riesgo? | De 4 a 6 tarjetas KPI/KRI con semáforo; línea de pagos por mes; titular dinámico |
| **3 · Pagos y controles** | ¿Dónde fallan los controles de pago? | Matriz de prueba por centro de costo; barras por aprobador; línea de pagos por día con los días no hábiles resaltados; ejecución presupuestal |
| **4 · Cartera** | ¿Cumple la cartera la política? | Cartera vencida por línea y municipio; créditos fuera de política; concentración; tasa de incumplimiento por asesor |

### Receta visual por página

Cada línea indica **qué visual** y **qué campos** poner. Las medidas son las de los pasos 6, 9 y 10; para las que aún no ha escrito, vuelva a esta página cuando las tenga.

**Página 1 · Calidad de datos**
- *Tarjetas:* `N° pagos` y `N° excepciones`.
- *Barras horizontales:* eje `tExcepcionesCalidad[regla]`, valor `N° excepciones`.
- *Tabla:* `tReglas` (regla, clasificación, registros, tratamiento).
- *Tabla:* `tPerfilado`, con formato condicional en `% vacíos` y `% errores`.

**Página 2 · Resumen ejecutivo**
- *Tarjetas con semáforo (de 4 a 6):* `Total pagado`, `% pagos sin segregación`, `% pagos en día no hábil`, `Ejecución presupuestal %`, `Indicador de cartera vencida` y `% pagos con alerta`. Color de fondo por reglas con los umbrales de su matriz (*Formato → Valor de la celda / Color de fondo → Reglas*).
- *Línea:* eje `dCalendario[anio_mes]`, valor `Total pagado` (tendencia mensual).
- *Cuadro de texto* con el titular dinámico (*fx → Valor de campo*).

**Página 3 · Pagos y controles**
- *Matriz:* filas `dCentrosCosto[centro_costo]`; valores `Pagos sin segregación`, `Pagos en día no hábil`, `Pagos sobre límite de aprobación` y `Pagos en grupos duplicados`, con escala de color.
- *Barras:* eje `dEmpleados[usuario_sistema]` (el aprobador), valor `Pagos sin segregación`, ordenadas de mayor a menor.
- *Columnas por día:* eje `dCalendario[fecha]`, valores `N° pagos` y `Pagos en día no hábil` (los días no hábiles se distinguen del resto por el color de la segunda serie).
- *Barras:* eje `dCentrosCosto[centro_costo]`, valor `Ejecución presupuestal %`. Los pagos de enero de 2026 no tienen presupuesto: filtre el año 2025 con el segmentador.

**Página 4 · Cartera**
- *Barras:* eje `fCreditos[linea]`, valores `Saldo cartera` y `Saldo vencido > 30 días`.
- *Barras (las 10 primeras):* eje `fCreditos[municipio]`, valor `Indicador de cartera vencida`.
- *Tarjetas:* `Créditos fuera de política`, `Créditos con calificación inconsistente`, `Concentración top 10 clientes`.
- *Barras (las 10 primeras):* eje `fCreditos[id_asesor]`, valor `Tasa de incumplimiento 12m`.


**Haga, en cada página:**
1. **Escriba un titular que afirme una conclusión**, no un nombre. No «Gráfico de pagos», sino «El X % de los pagos se aprobó sin segregación de funciones» (con la cifra de su medida).
2. **Agregue un segmentador de fecha** y una **nota de fuente** (de dónde salen los datos y con qué corte).
3. **Elija el gráfico según la tarea:** comparar → barras; tendencia → líneas; composición → barras apiladas al 100 %; relación → dispersión; detalle → tabla con formato condicional.
4. **Dé a cada indicador su umbral, su responsable y su frecuencia**, tomados de la matriz del paso 7. Para el semáforo, use formato condicional por regla (*Formato de datos → Color de fondo → Reglas*) con los umbrales de la matriz.
5. **Use el color con significado:** gris para el contexto y un color de acento para lo que requiere atención. Rojo y verde solo en semáforos y siempre con texto o ícono.

**Titulares dinámicos.** Una medida de texto que cambia con los filtros, para el título de la página:

```dax
Titular pagos sin segregación =
FORMAT ( [Pagos sin segregación], "#,0" ) & " pagos ("
    & FORMAT ( [% pagos sin segregación], "0.0%" ) & ") los registró y aprobó el mismo usuario"
```

Úsela en el título de un cuadro de texto con *fx → Valor de campo*. Escriba al menos uno por página con **sus** cifras y **sus** palabras.

**Tooltip y drillthrough (obligatorio al menos uno):**
- *Tooltip:* cree una página nueva con *Formato de página → Tamaño de página: Información sobre herramientas* y *Permitir el uso como información sobre herramientas*; agregue las medidas de detalle (valor, proveedor). Luego, en el visual que debe mostrarlo, *Formato → Información sobre herramientas → Tipo: Página*.
- *Drillthrough:* cree una página «Detalle del proveedor» con `dProveedores[razon_social]` en *Obtener detalles* y una tabla de sus pagos. Desde un visual, clic derecho → *Obtener detalles*.

**Y en el archivo:**
- Agregue **texto alternativo** a los visuales clave (*Formato → General → Texto alternativo*).
- Pase esta **lista de verificación** página por página:
  - [ ] **Un mensaje por visual.** Si un visual necesita leyenda para entenderse, probablemente sobra información.
  - [ ] **Gráfico según la tarea:** comparar → barras; tendencia → líneas; composición → barras apiladas al 100 % (evite los anillos de más de 3 categorías); relación → dispersión; detalle → tabla con formato condicional.
  - [ ] **Color con significado:** gris para el contexto y un color de acento para lo que requiere atención. Rojo y verde solo en semáforos y siempre con texto o ícono (personas con daltonismo).
  - [ ] **Ejes que empiezan en cero** en las barras, y escalas consistentes entre visuales comparables.
  - [ ] **Sin efectos 3D, sombras ni decoración.**
  - [ ] **Orden de lectura en Z:** lo más importante arriba a la izquierda.
  - [ ] **Formato de números:** millones con separador («$ 1.234 M»), porcentajes con un decimal.
  - [ ] **Interacción útil:** tooltips con el detalle del pago y drillthrough del proveedor a sus pagos.
  - [ ] **Accesibilidad:** texto alternativo en los visuales clave y contraste suficiente.

**Cómo sabe que está bien:** pida a alguien ajeno al equipo que mire cada página 30 segundos. Si no puede decirle la conclusión, rediseñe.

**Errores frecuentes:** gráfico circular con muchas categorías, eje truncado, colores sin significado, títulos como «Visual 3», una tabla de 6.000 filas sin filtro y una tarjeta de «Total pagado» sin periodo ni comparación.

**Resultado:** cuatro páginas con titulares que concluyen.

---

## Paso 9 · Detecte anomalías (página 5: Analítica forense)

**Objetivo:** pasar de los controles simples a las pruebas que distinguen un error de una señal de fraude.

**Haga:**

### 9.1 Cargue los resultados precalculados

Estos pasos usan cuatro archivos precalculados que entrega el docente por el aula virtual o en un *release* del repositorio: `alertas_pagos.csv`, `puntaje_pagos.csv`, `benford_resumen.csv` y `creditos_puntaje.csv`. Copie los cuatro en `datos/resultados/` y **no los modifique**. Si aún no los tiene, pídaselos al docente. Contienen: las alertas por pago y prueba, el puntaje de anomalía de cada pago, el conteo observado de Benford y el puntaje de riesgo de cada crédito.

Cargue las alertas como una tabla nueva:

```m
// tAlertas
let
    Origen = fnLeerCsv("resultados\alertas_pagos.csv"),
    Tipos = Table.TransformColumnTypes(Origen, {{"id_pago", type text}, {"prueba", type text}, {"detalle", type text}})
in
    Tipos
```

Relacione `fPagos[id_pago]` (uno) con `tAlertas[id_pago]` (varios), dirección única: un pago puede tener varias alertas.

Agregue el puntaje de Isolation Forest **dentro de `fPagos`**, con estos pasos nuevos al final de la consulta (antes del `in`, y cambiando el `in` a `ConPuntaje`):

```m
    // ... (pasos anteriores hasta MontoRedondo)
    Puntaje = Table.TransformColumnTypes(fnLeerCsv("resultados\puntaje_pagos.csv"),
        {{"id_pago", type text}, {"if_puntaje", type number}, {"if_anomalo", Int64.Type}, {"n_alertas_reglas", Int64.Type}}, "en-US"),
    UnirPuntaje = Table.NestedJoin(MontoRedondo, {"id_pago"}, Puntaje, {"id_pago"}, "pun", JoinKind.LeftOuter),
    ConPuntaje = Table.ExpandTableColumn(UnirPuntaje, "pun", {"if_puntaje", "if_anomalo", "n_alertas_reglas"})
```

Después de agregarlo, **repita la validación del paso 5**: `fPagos` debe seguir teniendo 6.288 filas.

### 9.2 Benford

Cree la tabla de dígitos (*Modelado → Nueva tabla*) y relaciónela con `fPagos[primer_digito]`:

```dax
dDigitos = SELECTCOLUMNS ( GENERATESERIES ( 1, 9, 1 ), "digito", [Value] )
```

Relación: `dDigitos[digito]` (uno) → `fPagos[primer_digito]` (varios). **La ley de Benford en un minuto.** En muchos conjuntos de cifras financieras el primer dígito no es uniforme: el 1 aparece en cerca del 30 % de los casos y el 9 en menos del 5 %. Cuando un conjunto de pagos se aparta de esa distribución, señala **dónde mirar**, pero no prueba un fraude. Proporción esperada del primer dígito d: `log10(1 + 1/d)`.

| Primer dígito | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| Esperado (%) | 30,1 | 17,6 | 12,5 | 9,7 | 7,9 | 6,7 | 5,8 | 5,1 | 4,6 |

La **MAD** (desviación absoluta media) promedia la diferencia absoluta entre lo observado y lo esperado en los nueve dígitos. No depende del tamaño del conjunto. Rangos usuales para el primer dígito (Nigrini, 2012): 0,000 a 0,006 conformidad cercana; 0,006 a 0,012 aceptable; 0,012 a 0,015 marginal; más de 0,015 no conformidad. No aplica bien a números asignados (facturas, cédulas), a valores con topes de política, a precios fijos repetidos ni a conjuntos pequeños.

Las medidas de la carpeta *Benford*:

```dax
% observado Benford =
DIVIDE ( [N° pagos], CALCULATE ( [N° pagos], ALL ( dDigitos ) ) )

% esperado Benford = LOG10 ( 1 + 1 / SELECTEDVALUE ( dDigitos[digito] ) )

Diferencia Benford = [% observado Benford] - [% esperado Benford]

MAD Benford =
AVERAGEX (
    dDigitos,
    ABS ( [% observado Benford] - LOG10 ( 1 + 1 / dDigitos[digito] ) )
)

Conformidad Benford =
VAR mad = [MAD Benford]
RETURN
    SWITCH (
        TRUE (),
        mad <= 0.006, "Cercana",
        mad <= 0.012, "Aceptable",
        mad <= 0.015, "Marginal",
        "No conformidad"
    )

Titular Benford =
"MAD de " & FORMAT ( [MAD Benford], "0.000" ) & ": " & LOWER ( [Conformidad Benford] )
```

Los rangos de la MAD son los de la tabla de arriba. **Verifique** `% observado Benford` contra `benford_resumen.csv` (la proporción observada de cada dígito) y la MAD con pandas.

**Construya la gráfica:**
1. Inserte un **gráfico de columnas y líneas** (*Columnas agrupadas y de líneas*).
2. *Eje X compartido:* `dDigitos[digito]`. *Eje Y de columnas:* `% observado Benford`. *Eje Y de líneas:* `% esperado Benford`.
3. Agregue un **segmentador** con `fPagos[usuario_registra]` (*Segmentación de datos*, estilo lista). Sin selección, la gráfica muestra todos los pagos.
4. Recorra los usuarios uno por uno. Para cada uno, anote el `N° pagos` (una tarjeta) y la `MAD Benford`. Revise a cada usuario y responda por escrito:
- ¿Qué usuario se desvía de la distribución esperada?
- ¿Con cuántos registros? (Con pocos registros, una desviación no es concluyente.)
- ¿Es una señal o una prueba? ¿Qué más necesitaría para afirmarlo?

> Benford no aplica a números asignados (como los de factura) ni a valores con topes de política. Dígalo en las limitaciones.

### 9.3 Alertas, duplicados y reglas

```dax
N° alertas = COUNTROWS ( tAlertas )

Pagos con alerta = DISTINCTCOUNT ( tAlertas[id_pago] )

% pagos con alerta = DIVIDE ( [Pagos con alerta], [N° pagos] )

Valor de pagos con alerta =
CALCULATE ( [Total pagado], TREATAS ( VALUES ( tAlertas[id_pago] ), fPagos[id_pago] ) )

Color semáforo alertas =
SWITCH ( TRUE (), [% pagos con alerta] > 0.10, "#C0392B", [% pagos con alerta] > 0.05, "#E6A817", "#2E8B57" )

Titular alertas =
FORMAT ( [Pagos con alerta], "#,0" ) & " pagos (" & FORMAT ( [% pagos con alerta], "0.0%" )
    & ") tienen al menos una alerta, por $" & FORMAT ( [Valor de pagos con alerta] / 1000000, "#,0" ) & " M"
```

`Valor de pagos con alerta` usa `TREATAS` para sumar cada pago **una sola vez**, aunque tenga tres alertas. El semáforo (más de 10 % rojo, más de 5 % ámbar) es de una política ficticia: justifique o cambie el umbral en su matriz.

Construya la página con:
1. La gráfica de Benford (global y segmentada).
2. Una **tabla de alertas por prueba**: prueba, N° de pagos, valor en pesos e interpretación.
3. Los **duplicados**: pagos en grupos duplicados y valor potencialmente duplicado.
4. Un titular conclusivo.

### 9.4 Regla propia y comparación

1. **Diseñe y documente una regla propia** que no esté en las pruebas de `alertas_pagos.csv`. Por ejemplo, pagos del mismo valor a proveedores distintos el mismo día, o un proveedor cuyo único aprobador es siempre la misma persona. Escriba su enunciado, el riesgo que cubre y cuántos pagos marca.
   **Ejemplo resuelto de cómo se escribe una regla** (la suya debe ser distinta): «pagos del mismo valor, el mismo día, a más de un proveedor». Se cuentan los pagos de cada pareja fecha–valor que involucra a varios proveedores:

   ```dax
   Pagos mismo valor y día, proveedores distintos =
   SUMX (
       ADDCOLUMNS (
           SUMMARIZE ( fPagos, fPagos[fecha_pago], fPagos[valor] ),
           "n_pagos", CALCULATE ( COUNTROWS ( fPagos ) ),
           "n_prov", CALCULATE ( DISTINCTCOUNT ( fPagos[id_proveedor] ) )
       ),
       IF ( [n_prov] > 1, [n_pagos], 0 )
   )
   ```

   La receta es siempre la misma: **(1)** defina el grupo (`SUMMARIZE`), **(2)** calcule una propiedad del grupo (`CALCULATE` dentro de `ADDCOLUMNS`), **(3)** sume solo los grupos que cumplen la condición (`SUMX` con `IF`). Si su regla es sobre una sola fila (por ejemplo, «el valor supera tres veces el promedio del proveedor»), es más simple: una columna de control en Power Query o una medida con `FILTER`.
2. **Compare con `alertas_pagos.csv`.** Haga una tabla por prueba: cuántos pagos marca su regla, cuántos marca el archivo y cuántos tienen en común. **Explique las diferencias** (qué marca una y la otra no, y por qué).

**Cómo sabe que está bien:**
- [ ] La gráfica de Benford responde al segmentador por usuario.
- [ ] Para cada usuario que se desvía dice con cuántos registros y qué tan concluyente es.
- [ ] `Valor de pagos con alerta` no suma dos veces el mismo pago.
- [ ] Sus reglas del paso 6 coinciden, en lo esencial, con las pruebas de `alertas_pagos.csv` que miden lo mismo; las diferencias están explicadas.
- [ ] La regla propia está documentada con su conteo.

**Error frecuente:** concluir «fraude» por una desviación de Benford. Benford es una **señal** que orienta dónde mirar; confirmarla exige evidencia adicional (facturas, soportes, entrevista).

**Cuaderno:** complete las secciones 3 y 4.

**Resultado:** la página **Analítica forense**.

---

## Paso 10 · Priorice los casos (página 6: Priorización)

**Objetivo:** decirle al auditor por dónde empezar, porque no alcanza el tiempo para revisarlo todo.

**Haga:**

1. **Use el puntaje de Isolation Forest.** Ya está en `fPagos` (`if_puntaje`, `if_anomalo`, `n_alertas_reglas`). Isolation Forest asigna un puntaje de qué tan fácil es aislar un pago del resto: los pagos «raros» en conjunto (valor, fechas, usuarios) puntúan más alto. Es una señal estadística; **no dice por qué** un pago es raro ni si es fraude.
2. **Escriba las medidas** de la carpeta *Alertas*:

   ```dax
   Pagos marcados por Isolation Forest =
   CALCULATE ( [N° pagos], fPagos[if_anomalo] = 1 )

   Pagos prioridad alta =
   CALCULATE ( [N° pagos], fPagos[if_anomalo] = 1, fPagos[n_alertas_reglas] > 0 )
   ```

   «Prioridad alta» son los pagos que alertan las **reglas** y además marca el **modelo**: dos fuentes independientes de evidencia.
3. **Construya los visuales:**
   - *Matriz prueba × centro de costo:* filas `tAlertas[prueba]`, columnas `dCentrosCosto[centro_costo]`, valor `Pagos con alerta`, con escala de color.
   - *Dispersión:* detalle `fPagos[id_pago]`, eje X `fPagos[valor]` (suma), eje Y `fPagos[if_puntaje]` (promedio). Para destacar la prioridad alta, agregue `fPagos[if_anomalo]` en *Leyenda*.
4. **Arme la tabla de los 10 pagos de prioridad alta.** Visual de **tabla** con `fPagos[id_pago]`, `dProveedores[razon_social]`, `fPagos[valor]`, `fPagos[fecha_pago]`, `fPagos[usuario_registra]`, `fPagos[usuario_aprueba]` y `fPagos[if_puntaje]`. En el panel *Filtros*, para este visual: `if_anomalo` es 1 y `n_alertas_reglas` es mayor que 0. Luego, en el filtro `id_pago`, elija *N superiores → Superiores 10 → Por valor* `fPagos[valor]` (suma).
5. **Para tres de esos pagos**, escriba qué haría el auditor:

   | Pago | Procedimiento (qué revisaría) | Evidencia que pediría | Responsable de dársela |
   |---|---|---|---|
   | | | | |

6. **Si aplica**, integre el puntaje de crédito. Agregue a `fCreditos` los pasos (antes del `in`):

   ```m
       Puntaje = Table.TransformColumnTypes(fnLeerCsv("resultados\creditos_puntaje.csv"),
           {{"id_credito", type text}, {"prob_incumplimiento", type number}, {"perdida_esperada_simple", type number}, {"accion_recomendada", type text}}, "en-US"),
       UnirPuntaje = Table.NestedJoin(FueraPolitica, {"id_credito"}, Puntaje, {"id_credito"}, "pun", JoinKind.LeftOuter),
       ConPuntaje = Table.ExpandTableColumn(UnirPuntaje, "pun", {"prob_incumplimiento", "perdida_esperada_simple", "accion_recomendada"})
   ```

   y la medida:

   ```dax
   Pérdida esperada simple = SUM ( fCreditos[perdida_esperada_simple] )
   ```

7. **Escriba una nota de falsos positivos:** ¿cuántos de los pagos alertados esperaría que sean errores o casos legítimos? Justifique con un ejemplo (por ejemplo, un pago en día no hábil por cierre de mes).
8. Agregue un titular conclusivo.

**Cómo sabe que está bien:**
- [ ] La tabla de prioridad alta solo contiene pagos señalados por las reglas **y** por el modelo.
- [ ] Cada uno de los tres casos tiene procedimiento, evidencia y responsable.
- [ ] Puede explicar en una frase qué hace Isolation Forest y qué no puede decirle.
- [ ] `fCreditos` sigue con 3.200 filas.

**Resultado:** la página **Priorización**.

---

## Paso 11 · Sustente ante el comité y ajuste

**Objetivo:** presentar el tablero a quien decide, responder con evidencia y mejorar con lo que le digan.

**Prepare** una presentación de máximo **8 diapositivas**, o páginas del tablero en modo presentación. Tiene **12 minutos** de presentación y **10 de preguntas**.

| # | Contenido | Diapositivas |
|---|---|:-:|
| 1 | **El mensaje en una frase:** la conclusión principal, no «vamos a presentar…» | 1 |
| 2 | **Alcance:** población, periodo y pruebas realizadas | 1 |
| 3 | **Hallazgos priorizados por riesgo,** con cantidad y valor en pesos | 3 |
| 4 | **Causa probable y control que falló,** según el componente de COSO (ambiente de control, evaluación de riesgos, actividades de control, información y comunicación, o supervisión) | 1 |
| 5 | **Recomendaciones** con responsable, plazo e indicador de seguimiento | 1 |
| 6 | **Decisión que solicita al comité** | 1 |

**Haga:**
1. Escriba la primera diapositiva **al final**: la conclusión depende de lo que encontró.
2. **Ensaye con cronómetro.** Si pasa de 12 minutos, recorte hallazgos, no hable más rápido. Todos los integrantes deben hablar.
3. **Practique la demostración en vivo:** prepárese para abrir el tablero y filtrar ante una pregunta.
4. **Prepare las preguntas del comité.** Escriba una respuesta de dos frases para cada una:
   - ¿Cuánto dinero está en riesgo y con qué certeza?
   - ¿Esto es fraude o error? ¿Qué evidencia adicional necesitaría?
   - ¿Qué control falló: el diseño o la operación?
   - Si implementamos su tablero, ¿quién lo revisa, cada cuánto y qué pasa cuando un indicador está en rojo?
   - ¿Qué falsos positivos espera y cuánto cuesta revisarlos?
   - ¿Qué datos personales usa y quién debería tener acceso?
   - ¿Cómo sabemos que su modelo no está sesgado contra alguna región o asesor?
5. **Después de sustentar**, anote las observaciones del comité y **ajuste el tablero**. Deje constancia en el documento de equipo de qué cambió y qué quedó pendiente.

**Cómo sabe que está bien:**
- [ ] Abre con la conclusión y cierra con una decisión solicitada.
- [ ] Cada hallazgo trae cantidad y valor en pesos, y está respaldado en el tablero.
- [ ] Distingue lo que es señal de lo que es conclusión.
- [ ] Termina dentro de los 12 minutos.

**Errores frecuentes:** contar el proceso («primero hicimos…») en lugar de la conclusión, leer las diapositivas, afirmar fraude sin evidencia y no reconocer los límites del análisis.

**Resultado:** la sustentación y la lista de ajustes aplicados al tablero.

---

## Paso 12 · Escriba el informe ejecutivo

**Objetivo:** un texto que el comité lea en pocos minutos y con el que pueda decidir. Máximo **6 páginas**, más los anexos, sin jerga técnica.

| # | Sección | Qué escribir |
|---|---|---|
| 1 | **Resumen ejecutivo** (media página) | Contexto en una frase, máximo tres hallazgos cuantificados, la implicación y la recomendación. Debe leerse en 3 minutos |
| 2 | **Alcance y metodología** | Población (6.288 pagos de 2025 y 3.200 créditos), periodo, pruebas realizadas y limitaciones. Su definición de «anomalía», la estrategia que siguió (reglas primero, modelo primero o híbrida) y cómo trató los problemas de calidad |
| 3 | **Hallazgos priorizados** | Por cada hallazgo, **condición, criterio, causa, efecto (cantidad y valor) y recomendación** |
| 4 | **Diseño del monitoreo continuo** | Indicador, umbral, frecuencia de actualización, responsable y escalamiento. Responsable según las tres líneas: primera (quienes operan el proceso), segunda (riesgos y cumplimiento) o tercera (auditoría interna) |
| 5 | **Hoja de ruta de madurez analítica** | Tres pasos para COAGUA, **citando la lectura de cierre del curso** |

**Cómo escribir cada hallazgo** (el esquema de auditoría):

| Elemento | Responde | Forma de redacción |
|---|---|---|
| **Condición** | ¿Qué encontramos? | «N pagos por $X se registraron y aprobaron con el mismo usuario» |
| **Criterio** | ¿Qué debía ocurrir? | «La política exige que quien registra no apruebe» |
| **Causa** | ¿Por qué ocurrió? | «El sistema no lo impide; hipótesis por confirmar» |
| **Efecto** | ¿Qué consecuencia tiene? | «Riesgo de pagos sin revisión independiente por $X» |
| **Recomendación** | ¿Qué se debe hacer? | «Bloquear la combinación en el sistema; responsable, plazo e indicador» |

**Ejemplo completo de un hallazgo** (con cifras ilustrativas entre corchetes: reemplácelas por las suyas):

> **Hallazgo 1 · Pagos registrados y aprobados por el mismo usuario**
> **Condición:** [N] pagos por $[X] M ([P] % del valor pagado en 2025) los registró y los aprobó el mismo usuario.
> **Criterio:** la política de pagos exige que quien registra no apruebe, para que otra persona revise cada pago.
> **Causa probable:** el sistema de pagos no impide que un usuario con ambos permisos ejecute las dos funciones. Por confirmar con Tecnología.
> **Efecto:** riesgo de pagos sin revisión independiente por $[X] M; [N_u] usuarios concentran el [Q] % del valor.
> **Recomendación:** bloquear la combinación en el sistema; revisar los [N] pagos con su soporte. Responsable: Jefe de Tesorería. Plazo: [fecha]. Indicador: `% pagos sin segregación` en verde.

**Plantilla del resumen ejecutivo** (media página; escríbalo al final, con las cifras ya verificadas):

> *Contexto:* el comité de auditoría pidió revisar los riesgos de pagos y cartera de COAGUA en 2025. *Qué hicimos:* analizamos [N] pagos y [M] créditos con [K] pruebas. *Qué encontramos:* (1) …; (2) …; (3) … *Qué significa:* …, con una certeza [alta/media/baja] porque … *Qué recomendamos:* … *Qué decisión pedimos:* …

**Haga:**
1. Escriba primero los hallazgos (sección 3), después el monitoreo y la hoja de ruta, y al final el resumen.
2. **Verifique cada cifra contra el tablero.** Una cifra del informe que no coincide con el tablero resta credibilidad a todo el documento.
3. **Distinga señal de evidencia.** Escriba «el análisis sugiere» o «amerita revisión», no «se defraudó». Reconozca los falsos positivos y declare las limitaciones (qué no pudo verificar con estos datos).
4. En el **monitoreo**, responda a quién revisa el tablero, cada cuánto y qué pasa cuando un indicador está en rojo (a quién se escala y en qué plazo). Parta de la matriz del paso 7.
5. En la **hoja de ruta**, proponga tres pasos concretos de madurez y cite la lectura de cierre del curso como sustento.
6. **Pida a alguien ajeno al equipo** que lea el resumen ejecutivo. Si no entiende qué debe decidir, reescríbalo.

**Cómo sabe que está bien:**
- [ ] No pasa de 6 páginas sin contar los anexos.
- [ ] Cada hallazgo tiene condición, criterio, causa, efecto y recomendación.
- [ ] Cada cifra coincide con el tablero.
- [ ] El monitoreo dice quién, cada cuánto y qué hacer en rojo.
- [ ] La hoja de ruta cita la lectura de cierre del curso.

**Resultado:** el cuerpo del informe en PDF.

---

## Paso 13 · Agregue los anexos, revise y entregue

### Anexos

Todos salen de lo que ya produjo: ensámblelos, no los escriba de nuevo.

| Anexo | Contenido | De dónde sale |
|---|---|---|
| **A** | **Declaración de uso de IA generativa**, si la usó (media página): herramienta, para qué y cómo verificó el resultado. Si no la usó, dígalo | Su registro del equipo |
| **B** | **Diccionario de medidas** | Paso 7 |
| **C** | **Matriz de indicadores** | Paso 7 |
| **D** | **Anexo técnico**, con cuatro partes (abajo) | Pasos 2 a 5 |

**Anexo D, las cuatro partes:**
1. **Diagrama del modelo:** la captura de la vista de modelo del paso 5.
2. **Tabla de transformaciones:** por cada consulta, qué transformación se hizo, por qué y qué control habilita.
3. **Problemas de calidad y su tratamiento:** la lista del paso 4, con el conteo, la clasificación y la decisión (corregir, excluir o marcar).
4. **Tres preguntas de control** que el modelo permite responder, cada una con su **respuesta cuantificada**. Parta de las que escribió en el paso 1.

### Revisión final

Revise con calma, entre dos personas del equipo: una abre el archivo y la otra marca la lista.

**El `.pbix`:**
- [ ] Abre en otra carpeta cambiando solo `RutaDatos`, y **Actualizar** carga sin errores.
- [ ] No contiene credenciales ni rutas personales dentro de las consultas.
- [ ] Tiene las 9 consultas, al menos 3 columnas de control propias, `dCalendario` marcada como tabla de fechas y una relación inactiva usada con `USERELATIONSHIP`.
- [ ] `N° pagos` es 6.288 y el total pagado coincide con su cifra de control.
- [ ] Tiene las 6 páginas: Calidad de datos, Resumen ejecutivo, Pagos y controles, Cartera, Analítica forense y Priorización.
- [ ] Cada página tiene un titular que concluye, un segmentador de fecha y una nota de fuente.
- [ ] Hay al menos un tooltip o un drillthrough.
- [ ] El tablero incorpora la retroalimentación del comité.

**El cuaderno `.ipynb`:**
- [ ] Se ejecuta de principio a fin sin errores y está guardado con los resultados visibles.
- [ ] Tiene las 6 secciones, cada una con su texto de qué se calcula y su conclusión.
- [ ] La sección 6 muestra que los indicadores coinciden con Power BI.
- [ ] No contiene credenciales ni rutas personales.

**El PDF:**
- [ ] El informe no pasa de 6 páginas, sin contar los anexos.
- [ ] Cada hallazgo tiene condición, criterio, causa, efecto y recomendación.
- [ ] Cada cifra coincide con el tablero.
- [ ] El monitoreo dice quién revisa, cada cuánto y qué pasa cuando un indicador está en rojo.
- [ ] La hoja de ruta cita la lectura de cierre del curso.
- [ ] Los anexos A, B, C y D están completos.

**La entrega:**
- [ ] Los archivos se llaman `Equipo<N>_Final.pbix`, `Equipo<N>_Final.pdf` y `Equipo<N>_Final.ipynb`.
- [ ] Los entrega por el canal que indique el docente, **antes de la fecha límite**.

**Recuerde:**
- Los datos son **ficticios**: no atribuya los hallazgos a entidades reales ni los umbrales a normas reales.
- Use el **mínimo de datos personales** que necesite y justifique cada uno.
- Todo uso de IA generativa debe quedar declarado en el anexo A.


---

## Apéndice A · Si algo no funciona

| Síntoma | Causa probable | Qué hacer |
|---|---|---|
| *«Formula.Firewall: la consulta hace referencia a otras consultas…»* | Niveles de privacidad distintos entre orígenes | *Archivo → Opciones → Seguridad / Privacidad → Ignorar siempre los niveles de privacidad* (en el archivo actual) |
| `fPagos` tiene más de 6.288 filas tras un *merge* | La clave de la tabla unida se repite | Cuente los valores repetidos de la clave en la otra tabla; deben ser únicos |
| Una columna lógica sale toda en falso o toda nula | Tipos distintos al comparar (texto contra fecha) o clave que no cruza | Revise el icono de tipo en el encabezado; pruebe la comparación en 3 filas a mano |
| Una medida da el mismo valor sin importar los filtros | Usó una columna calculada, o un `ALL` que quita los filtros | Conviértala en medida; revise que no quede un `ALL` sin querer |
| Una medida devuelve «(En blanco)» | Ninguna fila cumple, o la relación no filtra | Pruebe con una tarjeta sin filtros; revise la dirección de la relación |
| *«Se encontró una dependencia circular»* | Dos medidas o columnas se llaman entre sí | Reescriba una para que no dependa de la otra |
| `DATEADD` da error | `dCalendario` no está marcada como tabla de fechas o tiene huecos | Márquela en la columna `fecha` |
| `% observado Benford` suma más de 100 % | El denominador respeta el filtro del dígito | Revise `ALL ( dDigitos )` en el denominador |
| Los totales por mes no coinciden con el total | Hay pagos fuera del calendario o sin fecha | Revise las fechas mínima y máxima de `fPagos` y `dCalendario` |
| El `.pbix` no abre en otro equipo | `RutaDatos` apunta a su carpeta | Cámbiela en *Transformar datos → Administrar parámetros* |

**Regla general:** cuando algo falle, **reduzca el problema**. Pruebe la columna o la medida con 3 filas que pueda calcular a mano; si coincide, el error está en el filtro, no en la fórmula.

## Apéndice B · Glosario

- **Anomalía:** un registro que se aparta de lo esperado y merece revisión. No es sinónimo de fraude.
- **Apetito de riesgo:** cuánto riesgo está dispuesta a aceptar la organización antes de actuar.
- **KPI / KRI:** indicador clave de desempeño / de riesgo. Un KRI avisa que un riesgo aumenta.
- **Segregación de funciones:** que quien registra una operación no sea quien la aprueba.
- **Falso positivo:** una alerta que resulta ser un caso legítimo.
- **Señal frente a evidencia:** la señal indica dónde mirar; la evidencia permite afirmar algo y otra persona puede verificarla.
- **Fraccionamiento:** dividir una operación en varias para quedar por debajo de un límite de aprobación.
- **Tres líneas:** primera (operación), segunda (riesgos y cumplimiento), tercera (auditoría interna).
- **COSO:** marco de control interno con cinco componentes: ambiente de control, evaluación de riesgos, actividades de control, información y comunicación, y supervisión.
- **Hecho y dimensión:** tabla de eventos que se suman o cuentan, y tabla que describe por qué se cortan.
- **ETL:** extraer, transformar y cargar los datos; en esta guía, Power Query.
- **Isolation Forest:** modelo que puntúa qué tan fácil es aislar un registro del resto; un puntaje alto indica un registro raro, no una causa.
