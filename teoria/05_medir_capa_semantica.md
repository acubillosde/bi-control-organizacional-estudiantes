# Teoría 5 de 8 · Medir: la capa semántica

*CRISP-DM, fases 4 y 5.* Escribir una sola vez qué significa cada cifra, para que todos los tableros digan lo mismo.

## Ideas clave

| Idea | Qué es | Una analogía |
|---|---|---|
| **Capa semántica** | La capa entre los datos y el tablero que guarda las definiciones: medidas, relaciones y jerarquías con nombre. | El diccionario oficial de la empresa. |
| **Modelo semántico de Power BI** | El modelo con sus tablas, relaciones y medidas; los informes se conectan a él. | Una cocina central de la que salen todos los platos. |
| **Medida DAX** | Una fórmula con nombre que se calcula según el filtro activo. | La misma pregunta a distintos grupos da distintas respuestas. |
| **Contexto de fila y de filtro** | El contexto de fila mira una fila; el de filtro mira el conjunto que dejan los filtros. | Leer una línea frente a leer una página. |
| **Definición única** | Un nombre, una fórmula, un responsable. Evita las «tres cifras de marzo». | Una sola hora oficial para toda la oficina. |
| **KPI, KRI y KCI** | Indicadores de desempeño, de riesgo y de control. | Velocímetro, luz de aceite y cinturón de seguridad. |
| **Umbral** | El valor donde el indicador cambia de estado; depende del nivel de agregación. | La marca roja del termómetro. |

## Dónde se ve en Aurora

El correo de marzo trae tres cifras para «el pago del mes»; la capa semántica fija una (V06, V07 y V09).

Se construye en: V06, V07, V09. Siga el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html).

## Para leer más

- [Nota 6 · DAX desde cero](../lecturas/notas_conceptuales/06_dax_desde_cero.md)
- [Nota 5 · Claves y relaciones](../lecturas/notas_conceptuales/05_claves_cardinalidad_relaciones.md)

## Pregúntese

¿Por qué una definición única evita discusiones?

??? success "Una respuesta posible (ábrala después de pensar la suya)"
    Porque la discusión pasa de «mi número contra el tuyo» a «qué regla usa la medida», y esa regla está escrita y tiene responsable.

---

← [Modelar los datos](04_modelar.md) · [Comunicar: visualización y mensaje](06_comunicar.md) →
