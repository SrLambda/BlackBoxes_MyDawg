# Blackboxdawg

Blackboxdawg permite seleccionar e insertar bloques de código personalizables en Neovim. Los bloques se filtran por el tipo de archivo del buffer y se expanden con LuaSnip.

## Instalación

- Neovim 0.12 o posterior para instalar con `vim.pack`; [LuaSnip](https://github.com/L3MON4D3/LuaSnip) para expandir los bloques.
- Opcionalmente, [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) y los parsers de Tree-sitter `markdown` y `markdown_inline` para enriquecer la presentación de las descripciones. Sin este plugin, se muestra el texto Markdown.

Añade el plugin a tu configuración de Neovim. Si ya instalas LuaSnip, conserva esa entrada y no la dupliques.

```lua
vim.pack.add({
  {
    src = "https://github.com/L3MON4D3/LuaSnip",
    version = vim.version.range("2"),
  },
  "https://github.com/SrLambda/BlackBoxes_MyDawg.git",
})
```

Neovim registra `:Blackboxdawg` al cargar el paquete. No necesitas añadir el repositorio a `runtimepath`, registrar el comando manualmente ni ejecutar el `init.lua` del repositorio. El paquete no configura atajos globales.

## Insertar un bloque

1. Abre un archivo Python y comprueba, si es necesario, su tipo con `:set filetype?`.
2. Ejecuta `:Blackboxdawg`.
3. En el menú, mueve la selección con `j`/`k` o **↑**/**↓**. La descripción de la entrada seleccionada aparece en una ventana separada.
4. Pulsa **Enter** o **→** para entrar en una categoría o insertar el bloque. **←** vuelve al nivel anterior y mantiene seleccionada la categoría de la que saliste; en la raíz no hace nada. **Esc** cierra el menú desde cualquier nivel.
5. Rellena los campos del bloque insertado. Usa los atajos que hayas configurado en LuaSnip para avanzar o volver entre campos.

El menú usa el `filetype` actual de Neovim, no la extensión directamente. Al abrirlo solo se lee `catalog/<filetype>.json`; los cambios aparecen al volver a abrirlo. Si no hay bloques para ese tipo de archivo, no se abre ningún menú. Actualmente, solo Python tiene bloques definidos.

## Personalizar bloques

Edita el archivo del lenguaje en `catalog/`, por ejemplo `catalog/python.json`. Las claves de nivel superior son nombres de bloques o categorías, sin una clave adicional para el lenguaje. Por ejemplo, puedes agregar este bloque:

```json
{
  "Colecciones": {
    "_description": "Operaciones para organizar elementos.",
    "counter": {
      "description": "Cuenta las apariciones de los elementos de un iterable.",
      "implementation": "Pasa un iterable al constructor.\n\n**Requisitos:** módulo `collections` de la biblioteca estándar.",
      "body": ["${1:counts} = Counter(${2:iterable})$0"],
      "insertions": {
        "start": ["from collections import Counter"]
      }
    }
  }
}
```

- `description` explica qué hace el bloque; `implementation` explica cómo usarlo y sus requisitos. Ambos campos admiten Markdown.
- `_description` es un resumen opcional de la categoría, no una entrada del menú. Las categorías solo muestran ese resumen.
- `body` es una lista de líneas que LuaSnip expande en el cursor. Usa `$1` o `${1}` para un campo vacío, `${1:nombre}` para un campo con texto inicial y `$0` para la posición final. Los números indican el orden de navegación. Para escribir un `${` literal en `body`, escapa el signo de dólar (`\\$` en JSON).
- También se admiten bloques como listas de líneas directamente, sin descripción.

La vista previa del bloque muestra únicamente las zonas con código del catálogo. Usa `Ctrl-F` y `Ctrl-B` para recorrerla sin salir del menú.

Cada bloque tiene cuatro destinos. Solo **cursor** interpreta placeholders; los tres campos opcionales de `insertions` insertan texto literal.

| Destino | Campo del catálogo | Comportamiento |
| --- | --- | --- |
| **start** | `insertions.start` | Inserta al inicio del buffer, después del shebang y, en Python, después de la declaración de codificación si está en la primera línea o en la segunda tras una línea vacía o un comentario. No añade indentación. |
| **cursor** | `body` | Expande en la posición original del cursor, ajustada por las líneas insertadas encima. Conserva el texto a ambos lados y LuaSnip aplica la indentación de la línea a la expansión multilínea. Un `body: []` omite esta expansión. |
| **line** | `insertions.body-line` | Inserta justo encima de la línea original del cursor. Añade la indentación de esa línea a cada línea no vacía, sin quitar la indentación escrita en el catálogo. |
| **end** | `insertions.footer` | Inserta después de la última línea del buffer, sin añadir indentación. |

Si **start** y **line** coinciden en el mismo punto, **start** queda primero. **start** y **end** se omiten si sus líneas ya aparecen juntas e idénticas en cualquier parte del buffer; **line** se inserta cada vez. La colocación es textual: no detecta ámbitos, imports equivalentes, docstrings ni imports `__future__`. En archivos Python con esos encabezados, coloca manualmente tus imports después de ellos en lugar de usar **start**.

Con el historial de deshacer habilitado, un solo `u` revierte la inserción completa sin deshacer la edición anterior. Un catálogo con campos inválidos o expresiones `${...}` fuera de la sintaxis numérica indicada no abre el menú ni modifica el buffer.

Para organizar bloques en submenús, agrupa sus entradas dentro de un objeto con el nombre de la categoría.

## Desarrollo local

Para probar un clon local, añádelo a `runtimepath` en el `init.lua` de tu perfil de pruebas, en lugar de instalar Blackboxdawg con `vim.pack`. Mantén LuaSnip instalado.

```lua
vim.opt.runtimepath:prepend("/ruta/a/BlackBoxes_MyDawg")
```

Como alternativa, el `init.lua` de la raíz es una configuración experimental que registra atajos globales. Úsala solo si quieres probar esos atajos y no la cargues junto con el paquete.

Desde la raíz del repositorio, ejecuta:

```sh
nvim --headless -u NONE -i NONE -l tests/menu.lua
nvim --headless -u NONE -i NONE --cmd 'set rtp+=/ruta/a/LuaSnip' -l tests/catalog.lua
```

Para comprobar la carga como paquete nativo sin instalarlo desde GitHub, usa un directorio temporal:

```sh
(
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  mkdir -p "$tmp/pack/test/start"
  ln -s "$PWD" "$tmp/pack/test/start/BlackBoxes_MyDawg"
  touch "$tmp/init.lua"
  XDG_STATE_HOME="$tmp/state" nvim --headless -i NONE -u "$tmp/init.lua" \
    --cmd "set packpath^=$tmp" --cmd 'set rtp+=/ruta/a/LuaSnip' -l tests/package.lua
)
```
