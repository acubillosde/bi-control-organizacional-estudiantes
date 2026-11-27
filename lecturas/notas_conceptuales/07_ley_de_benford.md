# S3 · Lectura 7: ley de Benford (15 min)

En muchos conjuntos de cifras financieras, el primer dígito no es uniforme: el 1 aparece en cerca del 30 % de los casos y el 9 en menos del 5 %. La ley de Benford describe esa distribución; cuando un conjunto de pagos se aparta de ella, señala dónde mirar, pero no prueba un fraude.

| Primer dígito | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| Proporción esperada (%) | 30,1 | 17,6 | 12,5 | 9,7 | 7,9 | 6,7 | 5,8 | 5,1 | 4,6 |

```mermaid
xychart-beta
    title "Proporción esperada por primer dígito (Benford)"
    x-axis "Primer dígito" ["1", "2", "3", "4", "5", "6", "7", "8", "9"]
    y-axis "Porcentaje" 0 --> 35
    bar [30.1, 17.6, 12.5, 9.7, 7.9, 6.7, 5.8, 5.1, 4.6]
```

*Calculado con P(d) = log10(1 + 1/d), dígitos 1 a 9.*

La proporción esperada para cada primer dígito d (de 1 a 9) es:

```math
P(d) = \log_{10}\left(1 + \frac{1}{d}\right)
```

En Power BI, esa fórmula es la medida `Esperado Benford = LOG10 ( 1 + 1 / SELECTEDVALUE ( fPagos[primer_digito] ) )`.

## Cuándo aplica y cuándo no

Aplica a cifras que abarcan varios órdenes de magnitud y surgen de muchos procesos independientes: pagos a proveedores, facturas, saldos.

No aplica, o debe leerse con mucha cautela, cuando:

- Las cifras tienen mínimos o máximos fijados por política (topes de viáticos, límites de aprobación).
- Son números asignados, no medidos (números de factura, cédulas, códigos).
- El conjunto es pequeño: con pocos cientos de registros, las desviaciones aleatorias son grandes.
- Hay tarifas o precios repetidos (un arriendo mensual fijo concentra el mismo primer dígito).

## Cómo medir la desviación: chi cuadrado y MAD

- **Chi cuadrado** compara lo observado con lo esperado y entrega un valor p. Su problema: con miles de registros, casi cualquier diferencia pequeña resulta "significativa", y la prueba rechaza conjuntos perfectamente normales.
- **MAD** (desviación absoluta media) promedia la diferencia absoluta entre la proporción observada y la esperada en los nueve dígitos. No depende del tamaño del conjunto y por eso es la medida recomendada por Nigrini para auditoría.

Rangos de MAD para el primer dígito (Nigrini, 2012):

| MAD | Conformidad |
| --- | --- |
| 0,000 a 0,006 | Cercana |
| 0,006 a 0,012 | Aceptable |
| 0,012 a 0,015 | Marginal |
| Mayor que 0,015 | No conformidad |

En Aurora, el conjunto completo de pagos tiene MAD de 0,014 (marginal), mientras que los 290 pagos del usuario aur006 tienen 0,090: muy lejos de la conformidad. La lectura correcta es "los pagos de aur006 merecen revisión", no "aur006 cometió fraude": el siguiente paso es pedir el soporte de esos pagos y la explicación del usuario.

## Autoevaluación

1. ¿Por qué Benford no se aplica a los números de factura?
2. ¿Por qué se prefiere la MAD al chi cuadrado en un conjunto de 1.808 pagos?
3. Si un usuario tiene MAD alta, ¿qué evidencia pediría antes de concluir?
