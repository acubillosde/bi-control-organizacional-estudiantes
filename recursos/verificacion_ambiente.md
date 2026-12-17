# Verificación de ambiente (3 minutos)

Antes de la primera clase, compruebe que su computador está listo. No instala nada: solo revisa.

## Pasos

1. Abra el cuaderno en Google Colab: [verificar el ambiente](https://colab.research.google.com/github/acubillosde/bi-control-organizacional-estudiantes/blob/main/casos/00_verificar_ambiente.ipynb). Necesita una cuenta de Google.
2. Elija *Entorno de ejecución → Ejecutar todo*.
3. Lea la última línea. El resultado tiene tres niveles:

| Resultado | Qué significa | Qué hacer |
|---|---|---|
| 🟢 **Listo** | Python, pandas y los seis archivos de Aurora están bien. | Envíe el resumen al docente. |
| 🟡 **Listo con avisos** | Algo difiere (por ejemplo, un número de filas), pero puede trabajar. | Revise las líneas con 🟡 y envíe el resumen. |
| 🔴 **Falta algo** | No se pudo leer un archivo, o faltan columnas, o las tildes se ven mal. | Corrija la línea con 🔴 y ejecute de nuevo. |

4. Copie el bloque entre «Copie desde aquí» y «Hasta aquí» y envíelo al docente por el canal que él indique. El cuaderno no pide ni imprime contraseñas.

El nivel no depende solo del color: cada línea dice con palabras qué revisó.

## Si usa Mac

Power BI Desktop solo existe para Windows. En Mac el cuaderno de Colab funciona igual (corre en el navegador), pero para construir en Power BI necesita una de las alternativas de la [instalación y entorno de trabajo](instalacion.md). Anote en el resumen que usa Mac para que el docente lo sepa.

## Si algo sale mal

| Síntoma | Qué hacer |
|---|---|
| El cuaderno no abre | Inicie sesión en Google y vuelva a abrir el enlace |
| «No se pudo leer» un archivo | Revise su conexión a internet; si sigue, descargue los archivos ([datos de Aurora](../sitio/datos_aurora.md)), súbalos a Colab y cambie `BASE` por `''` |
| Las tildes se ven como `Ã©` | Los archivos se abrieron con otra codificación: descárguelos de nuevo sin abrirlos con Excel |
