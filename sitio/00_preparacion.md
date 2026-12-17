# Módulo 00 · Preparación

<div class="metadatos" markdown="1">
<p markdown="1"><strong>⏱️ Tiempo</strong> unos 15 minutos para la carga (por la guía) más 3 minutos de verificación</p>
<p markdown="1"><strong>📍 Dónde</strong>Power BI Desktop (Windows) y Google Colab</p>
<p markdown="1"><strong>🧰 Herramientas</strong>Power BI Desktop, el navegador, los seis CSV de Aurora</p>
<p markdown="1"><strong>📅 Agenda</strong>Antes de la primera verificación (V01). La fecha la fija el docente: por confirmar. Sin evidencia calificada</p>
</div>

<div class="ruta" markdown="1">
![Ruta del módulo 00: de los datos a la decisión, con las etapas de este módulo resaltadas](../assets/ruta_00.svg)
</div>

![Mapa de Aurora en cinco capas, de los seis CSV a la decisión](../assets/mapa_aurora.svg)

[Ver el mapa por fases](../recursos/mapa_aurora_interactivo.html), para seguir en qué fase va el curso.

Aurora es el caso que el docente resuelve a la vista; usted comprueba cada cifra en **su** Power BI. Este módulo deja el ambiente listo para que las 17 verificaciones funcionen a la primera.

## Al terminar usted va a…

- Tener Power BI Desktop instalado y los seis archivos de Aurora en su computador.
- Tener las seis tablas cargadas en Power BI con los nombres que usa la guía.
- Haber ejecutado la verificación de ambiente y enviado su resumen al docente.

## Conceptos de este módulo

| Concepto | Qué es, en una frase | Una analogía | Para leer más |
|---|---|---|---|
| **Verificación de ambiente** | Una prueba corta que revisa que Python, los datos y las herramientas están listos antes de la clase. | El ensayo de luces antes de abrir el telón. | [Verificación de ambiente](../recursos/verificacion_ambiente.md) |
| **Consulta de Power Query** | Cada archivo que carga se convierte en una consulta con nombre propio. | Una receta que se puede repetir con otro archivo. | [Preparación de la guía](../casos/verificacion_aurora.md#preparación-una-sola-vez) |
| **Tipo de dato** | La clase de valor de una columna: fecha, número o texto. | Etiquetar el frasco: sal y azúcar se parecen hasta que se prueban. | [Paso 6 de la guía](../casos/verificacion_aurora.md#paso-6--revise-los-encabezados-y-los-tipos-de-dato) |

## Teoría de este módulo

Si quiere entender el porqué antes o después de construir:

- [Conectar y preparar los datos](../teoria/03_conectar_preparar.md): Traer los datos desde su fuente y dejarlos listos sin alterar el original.

## Antes de empezar

- [ ] Un computador con Windows, o la alternativa para Mac de la [instalación](../recursos/instalacion.md).
- [ ] Una cuenta de Google para abrir el cuaderno en Colab (no hay que instalar nada).
- [ ] Unos 20 minutos sin interrupciones.

## Pasos

### Paso 1 · Instale Power BI Desktop y descargue los datos

1. Instale Power BI Desktop siguiendo la [instalación y entorno de trabajo](../recursos/instalacion.md). Es gratuito. Si usa Mac, la misma página explica las alternativas.
2. Descargue los seis archivos de Aurora: [datos de Aurora](datos_aurora.md) (o *Code → Download ZIP* en el repositorio). No abra los CSV desde dentro del ZIP.

<div class="checkpoint" markdown="1">
✅ **Checkpoint 1.** Power BI abre y muestra su versión en *Ayuda → Acerca de*, y usted ve los seis archivos CSV en una carpeta de su computador.
</div>

### Paso 2 · Ejecute la verificación de ambiente

1. Abra el cuaderno [`00_verificar_ambiente.ipynb`](../casos/00_verificar_ambiente.ipynb) en Google Colab. Las instrucciones paso a paso están en [Verificación de ambiente](../recursos/verificacion_ambiente.md).
2. Ejecútelo completo. El resultado tiene tres niveles: **listo**, **listo con avisos** o **falta algo**.
3. Copie el bloque de resumen que imprime el cuaderno y envíelo al docente por el canal que él indique.

<div class="checkpoint" markdown="1">
✅ **Checkpoint 2.** El cuaderno termina con un resultado de tres niveles y usted envió el resumen. Si dice «falta algo», corrija lo que señala antes de seguir.
</div>

??? success "Resultado esperado de la verificación de ambiente"
    El cuaderno compara cada archivo con las filas de la guía de verificación (V01):

    | Qué | Valor |
    |---|---|
    | tiendas | 12 |
    | empleados | 36 |
    | limites_aprobacion | 4 |
    | proveedores | 47 |
    | pagos | 1.808 |
    | ventas_diarias | 4.371 |

### Paso 3 · Cargue las seis tablas en Power BI

La guía de verificación trae la preparación completa en siete pasos. Sígalos tal cual: son los de la [Preparación](../casos/verificacion_aurora.md#preparación-una-sola-vez).

1. Cree un informe en blanco, guárdelo como `aurora_equipoNN.pbix` y desactive la detección automática de relaciones (paso 2 de la guía).
2. Abra los seis CSV con *Texto o CSV* y elija **Transformar datos** (pasos 3 y 4).
3. Cambie los nombres de las consultas así (paso 5):

| Archivo | Nombre de la consulta |
|---|---|
| `pagos` | **fPagos** |
| `ventas_diarias` | **fVentas** |
| `proveedores` | **proveedores_crudo** |
| `tiendas` | **dTiendas** |
| `empleados` | **dEmpleados** |
| `limites_aprobacion` | **dLimites** |

4. Revise encabezados y tipos de dato (paso 6): las fechas como Fecha, los valores como números, y el NIT y las cuentas como **Texto**.
5. *Cerrar y aplicar*, y compruebe que en la vista Modelo hay seis tablas sin líneas entre ellas (paso 7).

<div class="checkpoint" markdown="1">
✅ **Checkpoint 3.** Hay seis tablas con los nombres de la tabla de arriba, las fechas son de tipo Fecha, las tildes se leen bien (por ejemplo «Belén») y no hay relaciones creadas todavía.
</div>

## Si algo sale mal

| Síntoma | Causa probable y qué hacer |
|---|---|
| Las tildes se ven mal («BelÃ©n») | La codificación no es UTF-8. En Power Query, abra el paso *Origen* y elija UTF-8 |
| Las columnas se llaman `Column1`, `Column2`… | Falta promover la primera fila: *Inicio → Usar la primera fila como encabezado* |
| Power BI pregunta si reemplazar el tipo | Elija *Reemplazar la actual* |
| El cuaderno de Colab dice «falta algo» | Lea la línea marcada en rojo: indica el archivo, la columna o la versión que falta |
| Una fórmula marca error por la coma | Su Power BI usa punto y coma como separador de argumentos: cámbielo en las fórmulas de la guía |

## Lo que aprendió

- El ambiente se verifica antes de la clase, no durante.
- Las seis tablas de Aurora se cargan con nombres fijos para que las fórmulas de la guía funcionen en todos los equipos.
- Un identificador (NIT, cuenta) es texto, aunque parezca un número.

## Lo que viene

En el [módulo 01](01_datos_a_decision.md) hará la primera verificación de datos: contar las filas de las seis tablas y empezar a construir columnas de control.

## Ahora hágalo usted en COAGUA

Su equipo repite esta preparación con los datos de COAGUA: cree el parámetro de ruta, la función de lectura y cargue las tablas con tipos explícitos.

- Carga de datos de su caso: [práctica 01 · ETL con Power Query](../practicas-powerbi/01_power_query/README.md), pasos 1 a 5.
- Datos de COAGUA: [diccionario de datos](../datos/README.md).

!!! note "Sin respuestas"
    COAGUA es el caso de su equipo: aquí no hay cifras ni soluciones suyas. Lo que aprendió con Aurora es el método, y sus hallazgos no se trasladan a COAGUA.
