# Inteligencia de Negocios para el Control Organizacional

Un curso práctico para encontrar riesgos en los datos de una organización y convertirlos en decisiones. Aquí aprende el método con un caso de demostración, **Tiendas Aurora**, que tiene las respuestas a la vista; después lo aplica a su propio caso.

<div class="ruta" markdown="1">
![Ruta del curso: datos, ETL, modelo, medidas, tablero, alertas y pruebas, hallazgo y decisión](assets/ruta_base.svg)
</div>

## El mapa de Aurora

Lo que construimos, capa por capa. Cada pieza dice en qué verificación se hace.

![Mapa de Aurora en cinco capas: de los seis archivos CSV a la decisión; cada pieza indica la verificación V01 a V17 donde se construye](assets/mapa_aurora.svg)

[Ver el mapa por fases](recursos/mapa_aurora_interactivo.html): lo ya construido se pinta de azul, lo que falta queda más claro y la fase actual parpadea. Se avanza con los botones o con las flechas del teclado.

Cada fase también tiene su explicación: [teoría por fase](teoria/README.md), desde entender el problema hasta prevenir y decidir.

## Cómo se trabaja cada módulo

1. **Prediga** en papel qué cree que va a dar.
2. **Construya** la cifra en Power BI.
3. **Contraste** con Python: dos herramientas independientes.
4. **Compare** con lo que predijo y con el resultado esperado.
5. **Concluya** con una frase.

## Los módulos

| # | Módulo | Verificaciones | Tiempo |
|---|---|---|---|
| 00 | [Preparación](sitio/00_preparacion.md) | Ambiente y datos | unos 20 min |
| 01 | [U1 · De los datos a la decisión](sitio/01_datos_a_decision.md) | V01 a V06 | ver módulo |
| 02 | [U2 · Calidad, modelo e indicadores](sitio/02_calidad_modelo.md) | V07 a V09 | ver módulo |
| 03 | [U3 · Del tablero al mensaje](sitio/03_tablero_mensaje.md) | V10 a V12 | ver módulo |
| 04 | [U4 · Pruebas forenses](sitio/04_pruebas_forenses.md) | V13 a V17 | ver módulo |
| 05 | [U4 · De detectar a prevenir](sitio/05_detectar_a_prevenir.md) | Opcional, sin nota | 50 min |
| 06 | [Cierre y puente a COAGUA](sitio/06_cierre.md) | Plan de trabajo | por confirmar |

Empiece por el [módulo 00](sitio/00_preparacion.md). Los [datos de Aurora](sitio/datos_aurora.md) y la [verificación de ambiente](recursos/verificacion_ambiente.md) están a un clic.

!!! note "Qué no encontrará aquí"
    Este sitio no contiene soluciones del caso integrador de COAGUA. Allí las respuestas las encuentra su equipo.
