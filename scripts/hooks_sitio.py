"""Gancho de MkDocs: convierte en enlaces absolutos al repositorio los enlaces relativos que apuntan a archivos
que el sitio no incluye (guías de otras unidades, prácticas, laboratorios, cronograma...).

Así los textos de origen se escriben una sola vez, con enlaces relativos que funcionan en GitHub, y el sitio no
duplica ni expone páginas que no necesita.
"""
import posixpath
import re
from pathlib import Path

ENLACE = re.compile(r"(\]\()([^)\s#]+)(#[^)\s]*)?(\))")


def on_page_markdown(markdown, page, config, files):
    base = config.get("extra", {}).get("repo_blob", "")
    raiz = Path(config["docs_dir"])
    carpeta = posixpath.dirname(page.file.src_uri)

    def cambia(m):
        ruta = m.group(2)
        if re.match(r"^[a-z][a-z0-9+.-]*:", ruta) or ruta.startswith("/"):
            return m.group(0)
        destino = posixpath.normpath(posixpath.join(carpeta, ruta))
        if destino.startswith(".."):
            return m.group(0)
        archivo = files.get_file_from_path(destino)
        if archivo is not None and archivo.inclusion.is_included():
            return m.group(0)   # el sitio sí lo publica: MkDocs resuelve el enlace
        if not (raiz / destino).exists():
            return m.group(0)   # enlace roto de verdad: que lo señale la validación de MkDocs
        tipo = "tree" if (raiz / destino).is_dir() else "blob"
        url = base.replace("/blob/", f"/{tipo}/") + destino
        return f"{m.group(1)}{url}{m.group(3) or ''}{m.group(4)}"

    return ENLACE.sub(cambia, markdown)
