# Teoría 7 de 8 · Detectar: analítica forense y control interno

*CRISP-DM, fase 5 (evaluación).* Buscar señales de riesgo en los datos y decir con honestidad cuánto valen.

## Ideas clave

| Idea | Qué es | Una analogía |
|---|---|---|
| **Control interno** | El conjunto de políticas y actividades que dan seguridad razonable sobre los objetivos; COSO 2013 lo organiza en cinco componentes. | El sistema de frenos, luces y cinturones de un auto. |
| **Tres líneas** | Quien opera, quien supervisa el riesgo y quien audita de forma independiente. | El conductor, el taller y el inspector. |
| **Ley de Benford** | En muchas cifras financieras el primer dígito es 1 cerca del 30 % de las veces; la MAD mide cuánto se aparta lo observado. | Hay más libros que empiezan por A que por X. |
| **Duplicados y fraccionamiento** | Pagos repetidos o partidos para quedar bajo un límite de aprobación. | Pagar en cuotas de 9.999 para no pasar de 10.000. |
| **Segregación de funciones** | Quien registra una operación no debe ser quien la aprueba. | Quien cuenta el dinero no firma el cheque. |
| **Señal y evidencia** | Una señal orienta dónde mirar; la evidencia permite afirmar. Una alerta puede ser un falso positivo. | El humo no siempre es incendio: a veces es la tostada. |
| **Datos personales** | Cruzar cuentas de nómina identifica personas: se entrega a quien debe investigar, no a un tablero general. | El expediente se abre solo a quien lo necesita. |

## Dónde se ve en Aurora

Se aplican Benford, duplicados, cercanía al límite, segregación y cuentas compartidas, y se mide el valor de cada señal (V13 a V17).

Se construye en: V13, V14, V15, V16, V17. Siga el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html).

## Para leer más

- [Nota 7 · Ley de Benford](../lecturas/notas_conceptuales/07_ley_de_benford.md)
- [Unidad 4 · Analítica para el aseguramiento](../unidad-4/README.md)

## Pregúntese

Una prueba de Benford da una MAD alta. ¿Es fraude?

??? success "Una respuesta posible (ábrala después de pensar la suya)"
    No. Es una señal de que la distribución se aparta de lo esperado; hay que descartar causas legítimas (por ejemplo precios fijos) y buscar evidencia antes de afirmar nada.

---

← [Comunicar: visualización y mensaje](06_comunicar.md) · [Prevenir y decidir](08_prevenir_decidir.md) →
