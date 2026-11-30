# Catálogo de Python

**Leyenda**

- `[H✓]` Hoja: bloque que ya existe.
- Los nodos sin marca son categorías; no son bloques insertables.

```text
python
├── Tipos de datos
│   ├── Colecciones
│   │   ├── Colecciones básicas
│   │   │   ├── Listas [H✓]
│   │   │   ├── Tuplas [H✓]
│   │   │   ├── Conjuntos [H✓]
│   │   │   └── Diccionarios [H✓]
│   │   └── Módulo collections
│   │       ├── Counter [H✓]
│   │       ├── defaultdict [H✓]
│   │       ├── deque [H✓]
│   │       ├── namedtuple() [H✓]
│   │       ├── OrderedDict [H✓]
│   │       └── ChainMap [H✓]
│   ├── DataFrames (pandas)
│   │   ├── Crear un DataFrame                       [H✓]
│   │   ├── Inspeccionar filas, dimensiones y tipos  [H✓]
│   │   ├── Seleccionar columnas                     [H✓]
│   │   ├── Filtrar filas por condición              [H✓]
│   │   ├── Crear o modificar una columna           [H✓]
│   │   ├── Ordenar filas por columna                [H✓]
│   │   ├── Detectar valores faltantes               [H✓]
│   │   └── Agrupar y resumir datos                  [H✓]
│   └── Tipos de datos avanzados
│       ├── Registro de datos con dataclass [H✓]
│       ├── Enumeración con Enum [H✓]
│       ├── Decimales de precisión controlada [H✓]
│       └── Fecha y hora con zona horaria [H✓]
│
├── Funcionalidades
│   ├── Control de flujo
│   │   ├── if                                       [H✓]
│   │   ├── if-else                                  [H✓]
│   │   ├── if-elif-else                             [H✓]
│   │   ├── for                                      [H✓]
│   │   ├── for-range                                [H✓]
│   │   └── while                                    [H✓]
│   │
│   ├── Funciones y estructuras
│   │   ├── function                                 [H✓]
│   │   ├── lambda                                   [H✓]
│   │   └── class                                    [H✓]
│   │
│   ├── Módulos e importaciones
│   │   ├── import                                   [H✓]
│   │   ├── import-as                                [H✓]
│   │   └── from-import                              [H✓]
│   │
│   ├── Gestores de contexto
│   │   ├── with                                     [H✓]
│   │   └── with-open                                [H✓]
│   │
│   ├── Manejo de errores
│   │   ├── try-except [H✓]
│   │   ├── try-except-else-finally [H✓]
│   │   ├── Lanzar una excepción [H✓]
│   │   ├── Encadenar excepciones [H✓]
│   │   └── Definir una excepción propia [H✓]
│   ├── Entrada y salida
│   │   ├── Leer entrada interactiva [H✓]
│   │   ├── Convertir texto a número con validación [H✓]
│   │   ├── Escribir texto en un archivo [H✓]
│   │   ├── Escribir JSON [H✓]
│   │   └── Escribir filas CSV [H✓]
│   └── Concurrencia y asincronía
│       ├── Definir una corrutina [H✓]
│       ├── Ejecutar una corrutina desde un script [H✓]
│       ├── Ejecutar tareas con TaskGroup [H✓]
│       └── Procesar tareas con ThreadPoolExecutor [H✓]
│
├── Pruebas
│   ├── Caso de prueba con unittest [H✓]
│   ├── Probar una excepción esperada [H✓]
│   └── Ejecutar variantes con subTest [H✓]
│
└── Setups
    ├── Aplicación CLI
    │   └── main + argparse                          [H✓]
    │
    ├── Configuración
    │   ├── Variables de entorno
    │   │   ├── Leer una variable obligatoria [H✓]
    │   │   └── Leer una variable con valor predeterminado [H✓]
    │   └── Archivos de configuración
    │       ├── Cargar configuración TOML [H✓]
    │       └── Cargar configuración INI [H✓]
    │
    ├── Carga de archivos
    │   ├── Texto
    │   │   ├── Leer texto con pathlib [H✓]
    │   │   └── Procesar un archivo línea por línea [H✓]
    │   ├── JSON
    │   │   └── Cargar un archivo JSON [H✓]
    │   └── CSV
    │       └── Leer filas CSV como diccionarios [H✓]
    │
    ├── Logging
    │   ├── Configurar nivel y formato [H✓]
    │   └── Registrar una excepción con su traza [H✓]
    ├── Cliente HTTP
    │   ├── Realizar una petición GET con tiempo de espera [H✓]
    │   └── Enviar JSON y tratar errores HTTP [H✓]
    │
    ├── Base de datos
    │   ├── Conexión con SQLAlchemy
    │   │   ├── Crear un motor con URL configurable [H✓]
    │   │   ├── Abrir una sesión con contexto [H✓]
    │   │   └── Ejecutar una transacción con sesión [H✓]
    │   └── Migraciones con Alembic
    │       ├── Vincular los metadatos en env.py [H✓]
    │       └── Definir upgrade y downgrade de una revisión [H✓]
    │
    ├── API REST con FastAPI
    │   ├── Crear una aplicación mínima [H✓]
    │   ├── Definir un router y registrarlo [H✓]
    │   └── Recibir y validar un cuerpo JSON [H✓]
    ├── Pruebas
    │   ├── Fixture reutilizable con pytest [H✓]
    │   ├── Prueba parametrizada con pytest [H✓]
    │   └── Probar un endpoint con TestClient [H✓]
    │
    ├── Automatización
    │   ├── Procesar archivos por lotes [H✓]
    │   └── Crear una tarea periódica con sched [H✓]
    │
    └── Ciencia de datos
        ├── Carga de datos tabulares con pandas
        │   ├── Cargar una tabla desde Excel [H✓]
        │   └── Unir dos tablas por clave [H✓]
        ├── Operaciones con arreglos con NumPy
        │   ├── Crear un arreglo [H✓]
        │   ├── Cambiar dimensiones [H✓]
        │   ├── Seleccionar elementos por máscara [H✓]
        │   └── Resumir por eje [H✓]
        └── Machine Learning
            ├── Carga de datos
            │   ├── Cargar CSV con pandas                     [H✓]
            │   └── Separar características y objetivo        [H✓]
            ├── Separación de entrenamiento/prueba            [H✓]
            ├── Entrenamiento de modelos
            │   ├── Clasificación
            │   │   ├── Regresión logística                   [H✓]
            │   │   └── Árbol de decisión                     [H✓]
            │   ├── Regresión
            │   │   ├── Regresión lineal                      [H✓]
            │   │   └── Ridge                                 [H✓]
            │   └── Agrupamiento
            │       └── K-means                               [H✓]
            └── Evaluación
                ├── Métricas
                │   ├── Clasificación: precisión y F1         [H✓]
                │   ├── Regresión: MAE y R²                   [H✓]
                │   └── Agrupamiento: silueta                 [H✓]
                └── Gráficos
                    ├── Matriz de confusión con seaborn       [H✓]
                    └── Valores reales vs. predichos con Matplotlib [H✓]
```

El árbol muestra las 98 hojas y las mismas rutas de menú que `catalog/python.json`. El menú ordena los nombres de cada nivel; aquí se muestran agrupados en orden temático.

Los ejemplos de bibliotecas y frameworks se encuentran en las categorías de la tarea correspondiente; no hay una categoría separada para ellos.

## Bloques iniciales

Cada bloque distingue cuatro destinos. «En línea» inserta líneas fijas justo
encima de la línea del cursor y copia su indentación. «En el cursor» expande
el cuerpo del bloque mediante LuaSnip.

El plugin admite las cuatro zonas mediante `body` e `insertions` (consulta el
[esquema del catálogo](../README.md#personalizar-bloques)).
Las zonas fijas no interpretan placeholders.

### `if` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Ejecuta un bloque **solo si** se cumple una condición.
>
> **Implementación**
>
> Coloca la condición después de if y escribe el cuerpo indentado.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `condition`**: Escribe la condición.
> - **Final · `$0`**: el cursor queda en la línea indentada del cuerpo.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> if ${1:condition}:
>     $0
> ```

### `if-else` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Elige entre **dos bloques** según se cumpla o no una condición.
>
> **Implementación**
>
> Coloca la condición en if y la alternativa en else.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `condition`**: Escribe la condición.
> - **2 · `pass`**: Sustituye el contenido de la rama o del cuerpo.
> - **Final · `$0`**: el cursor queda dentro de `else`.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> if ${1:condition}:
>     ${2:pass}
> else:
>     $0
> ```

### `if-elif-else` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Evalúa **varias condiciones en orden** y ejecuta una alternativa si ninguna se cumple.
>
> **Implementación**
>
> Ordena las condiciones entre if y elif y reserva else para el caso restante.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `condition`**: Escribe la condición.
> - **2 · `pass`**: Sustituye el contenido de la rama `if`.
> - **3 · `other_condition`**: Escribe la condición alternativa.
> - **4 · `pass`**: Sustituye el contenido de la rama `elif`.
> - **Final · `$0`**: el cursor queda dentro de `else`.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> if ${1:condition}:
>     ${2:pass}
> elif ${3:other_condition}:
>     ${4:pass}
> else:
>     $0
> ```

### `for` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Recorre los elementos de un **iterable**, como una lista o una cadena.
>
> **Implementación**
>
> Indica el nombre del elemento y el iterable; escribe la acción en el cuerpo.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `item`**: Nombra el elemento de cada iteración.
> - **2 · `items`**: Indica el iterable.
> - **Final · `$0`**: el cursor queda en la línea indentada del cuerpo.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> for ${1:item} in ${2:items}:
>     $0
> ```

### `for-range` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Repite un bloque para cada número generado por `range()`.
>
> **Implementación**
>
> Configura el límite de range y escribe lo que debe repetirse.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `i`**: Nombra el índice.
> - **2 · `count`**: Indica cuántos números generará el rango.
> - **Final · `$0`**: el cursor queda en la línea indentada del cuerpo.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> for ${1:i} in range(${2:count}):
>     $0
> ```

### `while` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Repite un bloque **mientras** una condición sea verdadera.
>
> **Implementación**
>
> Escribe la condición de continuidad y actualiza el estado en el cuerpo cuando corresponda.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `condition`**: Escribe la condición.
> - **Final · `$0`**: el cursor queda en la línea indentada del cuerpo.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> while ${1:condition}:
>     $0
> ```

### `function` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Define una **función** con parámetros y un cuerpo personalizables.
>
> **Implementación**
>
> Declara el nombre y los parámetros con def y escribe el cuerpo indentado.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `function_name`**: Nombra la función.
> - **2 · sin valor inicial**: Escribe los parámetros si los necesitas.
> - **3 · `pass`**: Sustituye el contenido de la rama o del cuerpo.
> - **Final · `$0`**: el cursor queda al final del bloque.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> def ${1:function_name}(${2}):
>     ${3:pass}$0
> ```

### `class` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Define una **clase** con un cuerpo personalizable.
>
> **Implementación**
>
> Declara el nombre de la clase y añade métodos o atributos al cuerpo.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `ClassName`**: Nombra la clase.
> - **2 · `pass`**: Sustituye el contenido de la rama o del cuerpo.
> - **Final · `$0`**: el cursor queda al final del bloque.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> class ${1:ClassName}:
>     ${2:pass}$0
> ```

### `import` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Importa un **módulo** para acceder a sus componentes.
>
> **Implementación**
>
> Identifica el módulo y accede a sus miembros con su nombre calificado.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `module`**: Indica el módulo.
> - **Final · `$0`**: el cursor queda al final del bloque.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> import ${1:module}$0
> ```

### `import-as` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Importa un módulo con un **alias**.
>
> **Implementación**
>
> Indica el módulo y el alias que usarás en el resto del archivo.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `module`**: Indica el módulo.
> - **2 · `alias`**: Elige el alias.
> - **Final · `$0`**: el cursor queda al final del bloque.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> import ${1:module} as ${2:alias}$0
> ```

### `from-import` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Importa un **nombre** específico desde un módulo.
>
> **Implementación**
>
> Especifica el módulo de origen y el nombre que quieres traer al ámbito actual.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `module`**: Indica el módulo.
> - **2 · `name`**: Indica el nombre que se va a importar.
> - **Final · `$0`**: el cursor queda al final del bloque.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> from ${1:module} import ${2:name}$0
> ```

### `with` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Usa un **gestor de contexto** para administrar un recurso durante el bloque.
>
> **Implementación**
>
> Proporciona el gestor y el nombre opcional del recurso para usarlo dentro del bloque.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `context_manager`**: Indica el gestor de contexto.
> - **2 · `resource`**: Nombra el recurso.
> - **Final · `$0`**: el cursor queda en la línea indentada del cuerpo.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> with ${1:context_manager} as ${2:resource}:
>     $0
> ```

### `with-open` · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Abre un archivo y garantiza su **cierre al salir del bloque**, incluso si ocurre una excepción.
>
> **Implementación**
>
> Especifica la ruta y el modo de apertura; usa el archivo solo dentro del bloque.
>
> **Requisitos:** Python, sin dependencias externas.
>
> - **1 · `path`**: Escribe la ruta entre comillas.
> - **2 · `"r"`**: Indica el modo de apertura del archivo.
> - **3 · `file`**: Nombra el objeto de archivo.
> - **Final · `$0`**: el cursor queda en la línea indentada del cuerpo.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> with open(${1:path}, ${2:"r"}) as ${3:file}:
>     $0
> ```

## Bloques agrupados

Los bloques muestran la sintaxis literal de LuaSnip.

### Listas · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Declara una lista mutable.
>
> **Implementación**
>
> Agrupa los elementos entre corchetes y asigna la lista a una variable.
>
> **Requisitos:** Sin dependencias adicionales.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:items} = [${2:element}]$0
> ```

### Tuplas · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Declara una tupla de un elemento; la coma distingue la tupla de una expresión entre paréntesis.
>
> **Implementación**
>
> Agrupa el elemento entre paréntesis y deja la coma final.
>
> **Requisitos:** Sin dependencias adicionales.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:items} = (${2:element},)$0
> ```

### Conjuntos · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Declara un conjunto.
>
> **Implementación**
>
> Coloca los valores entre llaves para descartar duplicados.
>
> **Requisitos:** Sin dependencias adicionales.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:items} = {${2:element}}$0
> ```

### Diccionarios · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Declara un diccionario con un par clave-valor.
>
> **Implementación**
>
> Asocia una clave y su valor con dos puntos y encierra el par entre llaves.
>
> **Requisitos:** Sin dependencias adicionales.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:mapping} = {${2:key}: ${3:value}}$0
> ```

### Counter · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Cuenta los elementos de un iterable.
>
> **Implementación**
>
> Pasa el iterable al constructor y consulta el resultado por elemento.
>
> **Requisitos:** Módulo `collections` de la biblioteca estándar.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from collections import Counter
> ```
>
> **En el cursor**
>
> ```python
> ${1:counts} = Counter(${2:iterable})$0
> ```

### defaultdict · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Crea un diccionario con una fábrica para claves ausentes.
>
> **Implementación**
>
> Pasa una función fábrica al constructor para generar el valor ausente.
>
> **Requisitos:** Módulo `collections` de la biblioteca estándar.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from collections import defaultdict
> ```
>
> **En el cursor**
>
> ```python
> ${1:groups} = defaultdict(${2:list})$0
> ```

### deque · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Inicializa una cola de doble extremo a partir de un iterable.
>
> **Implementación**
>
> Pasa el iterable al constructor y opera en ambos extremos de la cola.
>
> **Requisitos:** Módulo `collections` de la biblioteca estándar.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from collections import deque
> ```
>
> **En el cursor**
>
> ```python
> ${1:queue} = deque(${2:iterable})$0
> ```

### namedtuple() · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Define un tipo de tupla con un campo nombrado.
>
> **Implementación**
>
> Da al tipo un nombre y uno o más campos identificados por nombre.
>
> **Requisitos:** Módulo `collections` de la biblioteca estándar.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from collections import namedtuple
> ```
>
> **En el cursor**
>
> ```python
> ${1:Record} = namedtuple("${1}", "${2:field_name}")$0
> ```

### OrderedDict · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Inicializa un diccionario ordenado cuando necesitas operaciones explícitas de reordenamiento.
>
> **Implementación**
>
> Construye el mapa a partir de pares clave-valor.
>
> **Requisitos:** Módulo `collections` de la biblioteca estándar.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from collections import OrderedDict
> ```
>
> **En el cursor**
>
> ```python
> ${1:ordered_items} = OrderedDict(${2:pairs})$0
> ```

### ChainMap · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Consulta varios diccionarios por prioridad sin copiarlos.
>
> **Implementación**
>
> Coloca primero el diccionario que debe tener prioridad en la búsqueda.
>
> **Requisitos:** Módulo `collections` de la biblioteca estándar.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from collections import ChainMap
> ```
>
> **En el cursor**
>
> ```python
> ${1:combined} = ChainMap(${2:primary_mapping}, ${3:fallback_mapping})$0
> ```

### Crear un DataFrame · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Crea un **DataFrame** a partir de datos en memoria. Requiere datos compatibles con el constructor.
>
> **Implementación**
>
> Pasa los datos al constructor y guarda la tabla resultante.
>
> **Requisitos:** pandas instalado.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import pandas as pd
> ```
>
> **En el cursor**
>
> ```python
> ${1:dataframe} = pd.DataFrame(${2:data})$0
> ```

### Inspeccionar filas, dimensiones y tipos · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Consulta las **primeras filas**, las dimensiones y los tipos de columna.
>
> **Implementación**
>
> Consulta las primeras filas, el tamaño y los tipos a través de los atributos del objeto.
>
> **Requisitos:** pandas y un DataFrame existente.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> print(${1:dataframe}.head(${2:5}))
> print(${1}.shape)
> print(${1}.dtypes)$0
> ```

### Seleccionar columnas · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Obtiene un **DataFrame** con las columnas indicadas. Requiere nombres de columna existentes.
>
> **Implementación**
>
> Usa la selección por etiquetas y especifica los nombres de las columnas.
>
> **Requisitos:** pandas y un DataFrame existente.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:selected} = ${2:dataframe}.loc[:, [${3:"column_name"}]]$0
> ```

### Filtrar filas por condición · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Selecciona filas mediante una **máscara booleana** alineada con el índice del DataFrame.
>
> **Implementación**
>
> Aplica la condición a la selección por etiquetas para conservar únicamente las filas coincidentes.
>
> **Requisitos:** pandas y un DataFrame existente.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:filtered} = ${2:dataframe}.loc[${3:condition}]$0
> ```

### Crear o modificar una columna · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Asigna un **valor o una expresión** a una columna. Si el nombre ya existe, reemplaza su contenido.
>
> **Implementación**
>
> Selecciona la columna por nombre y asígnale el valor o la expresión.
>
> **Requisitos:** pandas y un DataFrame existente.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:dataframe}[${2:"column_name"}] = ${3:value}$0
> ```

### Ordenar filas por columna · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Devuelve una tabla ordenada por una **columna existente**, sin modificar el original.
>
> **Implementación**
>
> Indica la columna y el sentido de ordenación y guarda el nuevo DataFrame.
>
> **Requisitos:** pandas y un DataFrame existente.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:sorted_rows} = ${2:dataframe}.sort_values(
>     by=${3:"column_name"},
>     ascending=${4:True},
> )$0
> ```

### Detectar valores faltantes · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Cuenta los **valores faltantes** de cada columna.
>
> **Implementación**
>
> Identifica las celdas ausentes y suma la máscara por columna.
>
> **Requisitos:** pandas y un DataFrame existente.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:missing_counts} = ${2:dataframe}.isna().sum()$0
> ```

### Agrupar y resumir datos · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Agrupa por una columna y calcula un **resumen** de otra. La agregación debe ser compatible con el tipo de los datos.
>
> **Implementación**
>
> Agrupa por la columna elegida y aplica la agregación a la columna de valores.
>
> **Requisitos:** pandas y un DataFrame existente.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:summary} = (
>     ${2:dataframe}.groupby(${3:"group_column"})[${4:"value_column"}]
>     .agg(${5:"sum"})
> )$0
> ```

### Registro de datos con dataclass · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Representa datos con una clase de registro.
>
> **Implementación**
>
> Anota los campos y aplica el decorador para que Python genere el inicializador.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from dataclasses import dataclass
> ```
>
> **En el cursor**
>
> ```python
> @dataclass
> class ${1:Record}:
>     ${2:field_name}: ${3:str}$0
> ```

### Enumeración con Enum · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Define un conjunto cerrado de identificadores.
>
> **Implementación**
>
> Declara los miembros como atributos de una subclase de Enum.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from enum import Enum
> ```
>
> **En el cursor**
>
> ```python
> class ${1:Choice}(Enum):
>     ${2:MEMBER} = ${3:1}$0
> ```

### Decimales de precisión controlada · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Representa un número decimal a partir de texto.
>
> **Implementación**
>
> Pasa una cadena al constructor para evitar arrastrar la representación de un número flotante.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from decimal import Decimal
> ```
>
> **En el cursor**
>
> ```python
> ${1:amount} = Decimal("${2:value}")$0
> ```

### Fecha y hora con zona horaria · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Obtiene una marca de tiempo inequívoca.
>
> **Implementación**
>
> Solicita la fecha y hora actual con la zona UTC explícita.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import  timezone
> from datetime import datetime
> ```
>
> **En el cursor**
>
> ```python
> ${1:timestamp} = datetime.now(timezone.utc)$0
> ```

### lambda · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Define una función anónima de una sola expresión, sin imponer dónde usarla.
>
> **Implementación**
>
> Escribe los parámetros y una sola expresión, cuyo valor se devuelve.
>
> **Requisitos:** Sin dependencias adicionales.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> lambda ${1:parameters}: ${2:expression}$0
> ```

### try-except · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Captura un error esperado sin ocultar otros fallos.
>
> **Implementación**
>
> Coloca la operación en try y limita except a la excepción que sabes tratar.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> try:
>     ${1:pass}
> except ${2:ValueError} as ${3:error}:
>     ${4:pass}$0
> ```

### try-except-else-finally · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Separa el tratamiento de errores, el caso exitoso y la limpieza.
>
> **Implementación**
>
> Captura el error en except, usa else para el éxito y finally para la limpieza.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> try:
>     ${1:pass}
> except ${2:ValueError}:
>     ${3:pass}
> else:
>     ${4:pass}
> finally:
>     ${5:pass}$0
> ```

### Lanzar una excepción · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Señala explícitamente una condición que impide continuar.
>
> **Implementación**
>
> Selecciona el tipo de excepción y describe la causa en el mensaje.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> raise ${1:ValueError}("${2:message}")$0
> ```

### Encadenar excepciones · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Traduce un error sin perder su causa original.
>
> **Implementación**
>
> Captura la excepción y encadena la nueva con raise from.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> try:
>     ${1:pass}
> except ${2:ValueError} as error:
>     raise ${3:RuntimeError}("${4:message}") from error$0
> ```

### Definir una excepción propia · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Identifica un fallo propio del dominio.
>
> **Implementación**
>
> Declara un tipo que herede de Exception y delimita cuándo se utiliza.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> class ${1:DomainError}(Exception):
>     """${2:Describe the error.}"""$0
> ```

### Leer entrada interactiva · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Lee una respuesta introducida en la terminal.
>
> **Implementación**
>
> Pasa el mensaje a input y guarda el texto devuelto.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:value} = input("${2:prompt}")$0
> ```

### Convertir texto a número con validación · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Convierte entrada textual y prevé un formato inválido.
>
> **Implementación**
>
> Coloca la conversión en try y decide qué hacer ante ValueError.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> try:
>     ${1:number} = ${2:int}(${3:text})
> except ValueError:
>     ${4:pass}$0
> ```

### Escribir texto en un archivo · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Guarda contenido de texto en disco.
>
> **Implementación**
>
> Construye la ruta y escribe el contenido en UTF-8.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from pathlib import Path
> ```
>
> **En el cursor**
>
> ```python
> Path("${1:path}").write_text(${2:text}, encoding="utf-8")$0
> ```

### Escribir JSON · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Serializa datos estructurados a un archivo JSON.
>
> **Implementación**
>
> Abre el destino en modo escritura y transmite los datos al serializador.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import json
> ```
>
> **En el cursor**
>
> ```python
> with open("${1:path}", "w", encoding="utf-8") as output:
>     json.dump(${2:data}, output, ensure_ascii=False, indent=2)$0
> ```

### Escribir filas CSV · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Vuelca filas tabulares a un archivo CSV.
>
> **Implementación**
>
> Abre el archivo con newline vacío y pasa las filas al escritor.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import csv
> ```
>
> **En el cursor**
>
> ```python
> with open("${1:path}", "w", encoding="utf-8", newline="") as output:
>     writer = csv.writer(output)
>     writer.writerows(${2:rows})$0
> ```

### Definir una corrutina · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Declara una función que puede suspenderse.
>
> **Implementación**
>
> Usa async def y coloca las operaciones asíncronas en el cuerpo.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> async def ${1:run}(${2:parameters}):
>     ${3:pass}$0
> ```

### Ejecutar una corrutina desde un script · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Inicia una corrutina desde código síncrono.
>
> **Implementación**
>
> Pasa el objeto corrutina a asyncio.run fuera de otro bucle activo.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import asyncio
> ```
>
> **En el cursor**
>
> ```python
> ${1:result} = asyncio.run(${2:coroutine})$0
> ```

### Ejecutar tareas con TaskGroup · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Coordina la vida de una tarea asíncrona.
>
> **Implementación**
>
> Crea la tarea dentro del grupo y consulta su resultado al salir del contexto.
>
> **Requisitos:** Python 3.11 o posterior; insertar dentro de una corrutina.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import asyncio
> ```
>
> **En el cursor**
>
> ```python
> async with asyncio.TaskGroup() as group:
>     ${1:task} = group.create_task(${2:coroutine})
> ${3:result} = ${1}.result()$0
> ```

### Procesar tareas con ThreadPoolExecutor · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Distribuye trabajo independiente entre hilos.
>
> **Implementación**
>
> Pasa la función y el iterable a map dentro del contexto del ejecutor.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from concurrent.futures import ThreadPoolExecutor
> ```
>
> **En el cursor**
>
> ```python
> with ThreadPoolExecutor() as executor:
>     ${1:results} = list(executor.map(${2:process_item}, ${3:items}))$0
> ```

### Caso de prueba con unittest · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Comprueba un resultado con unittest.
>
> **Implementación**
>
> Define un método de prueba en TestCase y compara el valor obtenido con el esperado.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import unittest
> ```
>
> **En el cursor**
>
> ```python
> class ${1:TestBehavior}(unittest.TestCase):
>     def test_${2:behavior}(self):
>         self.assertEqual(${3:actual}, ${4:expected})$0
> ```

### Probar una excepción esperada · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Comprueba que una operación rechaza un caso inválido.
>
> **Implementación**
>
> Ejecuta la operación dentro de assertRaises y selecciona el tipo esperado.
>
> **Requisitos:** Insertar en un método unittest.TestCase.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> with self.assertRaises(${1:ValueError}):
>     ${2:operation}()$0
> ```

### Ejecutar variantes con subTest · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Evalúa variantes sin perder la identificación de cada caso.
>
> **Implementación**
>
> Envuelve cada comprobación en subTest y calcula el resultado esperado para esa variante.
>
> **Requisitos:** Insertar en un método unittest.TestCase.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> for case in ${1:cases}:
>     with self.subTest(case=case):
>         self.assertEqual(${2:evaluate}(case), ${3:expected_for}(case))$0
> ```

### main + argparse · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Prepara una CLI con un argumento posicional y un cuerpo editable.
>
> **Implementación**
>
> Declara el argumento con argparse, procesa el resultado en main y deja la llamada protegida al final.
>
> **Requisitos:** Sin dependencias adicionales.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import argparse
> ```
>
> **En el cursor**
>
> ```python
> def main():
>     parser = argparse.ArgumentParser(description="${1:description}")
>     parser.add_argument("${2:argument_name}")
>     ${3:args} = parser.parse_args()
>     ${4:pass}$0
> ```
>
> **Footer**
>
> ```python
> if __name__ == "__main__":
>     main()
> ```

### Leer una variable obligatoria · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Obtiene un valor de configuración obligatorio.
>
> **Implementación**
>
> Accede al nombre en os.environ; al faltar la clave, Python lanza KeyError.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import os
> ```
>
> **En el cursor**
>
> ```python
> ${1:value} = os.environ["${2:VARIABLE_NAME}"]$0
> ```

### Leer una variable con valor predeterminado · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Obtiene un valor opcional sin fallar al faltar la variable.
>
> **Implementación**
>
> Pasa el nombre y el valor de respaldo a os.getenv.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import os
> ```
>
> **En el cursor**
>
> ```python
> ${1:value} = os.getenv("${2:VARIABLE_NAME}", "${3:default}")$0
> ```

### Cargar configuración TOML · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Carga una configuración TOML desde disco.
>
> **Implementación**
>
> Abre el archivo en modo binario y entrega el flujo a tomllib.load.
>
> **Requisitos:** Python 3.11 o posterior y un archivo TOML válido.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import tomllib
> ```
>
> **En el cursor**
>
> ```python
> with open("${1:path}", "rb") as source:
>     ${2:config} = tomllib.load(source)$0
> ```

### Cargar configuración INI · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Carga secciones y opciones de un archivo INI.
>
> **Implementación**
>
> Crea un ConfigParser y lee el archivo UTF-8 completo.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from configparser import ConfigParser
> ```
>
> **En el cursor**
>
> ```python
> ${1:config} = ConfigParser()
> with open("${2:path}", encoding="utf-8") as source:
>     ${1}.read_file(source)$0
> ```

### Leer texto con pathlib · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Recupera todo el texto de un archivo.
>
> **Implementación**
>
> Crea la ruta y lee su contenido con codificación explícita.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from pathlib import Path
> ```
>
> **En el cursor**
>
> ```python
> ${1:text} = Path("${2:path}").read_text(encoding="utf-8")$0
> ```

### Procesar un archivo línea por línea · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Procesa un archivo de texto sin cargarlo completo.
>
> **Implementación**
>
> Abre el archivo dentro de un contexto e itera sobre sus líneas.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> with open("${1:path}", encoding="utf-8") as source:
>     for ${2:line} in source:
>         ${3:pass}$0
> ```

### Cargar un archivo JSON · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Convierte un archivo JSON a datos utilizables en Python.
>
> **Implementación**
>
> Abre el archivo en UTF-8 y pásalo a json.load.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import json
> ```
>
> **En el cursor**
>
> ```python
> with open("${1:path}", encoding="utf-8") as source:
>     ${2:data} = json.load(source)$0
> ```

### Leer filas CSV como diccionarios · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Carga registros tabulares con nombres de columna.
>
> **Implementación**
>
> Lee la primera fila como encabezado mediante DictReader y materializa los registros.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import csv
> ```
>
> **En el cursor**
>
> ```python
> with open("${1:path}", encoding="utf-8", newline="") as source:
>     ${2:rows} = list(csv.DictReader(source))$0
> ```

### Configurar nivel y formato · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Establece el nivel y el formato del registro de la aplicación.
>
> **Implementación**
>
> Configura el registrador raíz con el nivel y patrón de mensajes deseados.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import logging
> ```
>
> **En el cursor**
>
> ```python
> logging.basicConfig(
>     level=logging.${1:INFO},
>     format="%(levelname)s %(name)s %(message)s",
> )$0
> ```

### Registrar una excepción con su traza · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Registra un error junto con su traza.
>
> **Implementación**
>
> Invoca exception sobre el registrador del módulo desde un manejador activo.
>
> **Requisitos:** Usar dentro de un manejador except para incluir la traza.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import logging
> ```
>
> **En el cursor**
>
> ```python
> logging.getLogger(__name__).exception("${1:message}")$0
> ```

### Realizar una petición GET con tiempo de espera · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Obtiene datos de un servidor mediante GET.
>
> **Implementación**
>
> Abre la URL con un tiempo de espera y lee los bytes de la respuesta.
>
> **Requisitos:** Una URL HTTP(S) de confianza.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from urllib.request import urlopen
> ```
>
> **En el cursor**
>
> ```python
> with urlopen("${1:url}", timeout=${2:10}) as response:
>     ${3:payload} = response.read()$0
> ```

### Enviar JSON y tratar errores HTTP · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Envía un documento JSON y permite tratar una respuesta HTTP de error.
>
> **Implementación**
>
> Serializa el cuerpo, configura la cabecera JSON y añade el manejo de HTTPError.
>
> **Requisitos:** Un endpoint HTTP(S) de confianza; personalizar el tratamiento del error.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import json
> from urllib.error import HTTPError
> from urllib.request import Request, urlopen
> ```
>
> **En el cursor**
>
> ```python
> request = Request(
>     "${1:url}",
>     data=json.dumps(${2:payload}).encode("utf-8"),
>     headers={"Content-Type": "application/json"},
>     method="POST",
> )
> try:
>     with urlopen(request, timeout=${3:10}) as response:
>         ${4:body} = response.read()
> except HTTPError as error:
>     ${5:pass}$0
> ```

### Crear un motor con URL configurable · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Prepara el motor para abrir conexiones a una base de datos.
>
> **Implementación**
>
> Obtén la URL desde una variable de entorno y pásala a create_engine.
>
> **Requisitos:** SQLAlchemy y el controlador del motor; definir la URL en el entorno.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import os
> from sqlalchemy import create_engine
> ```
>
> **En el cursor**
>
> ```python
> ${1:engine} = create_engine(os.environ["${2:DATABASE_URL}"])$0
> ```

### Abrir una sesión con contexto · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Delimita el uso de una sesión ORM.
>
> **Implementación**
>
> Crea la sesión con el motor indicado y realiza el trabajo dentro del contexto.
>
> **Requisitos:** SQLAlchemy y un motor existente; cerrar la sesión no confirma cambios.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from sqlalchemy.orm import Session
> ```
>
> **En el cursor**
>
> ```python
> with Session(${1:engine}) as ${2:session}:
>     ${3:pass}$0
> ```

### Ejecutar una transacción con sesión · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Aplica cambios ORM como una unidad.
>
> **Implementación**
>
> Abre una sesión y delimita la transacción con begin; una excepción provoca la reversión.
>
> **Requisitos:** SQLAlchemy y un motor existente; confirma al salir sin error.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from sqlalchemy.orm import Session
> ```
>
> **En el cursor**
>
> ```python
> with Session(${1:engine}) as session, session.begin():
>     ${2:pass}$0
> ```

### Vincular los metadatos en env.py · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Permite que Alembic compare el esquema con los modelos.
>
> **Implementación**
>
> Asigna los metadatos de la base declarativa a target_metadata de la revisión del entorno.
>
> **Requisitos:** Alembic inicializado y base declarativa; sustituir la asignación existente en env.py e importar los modelos para registrar su metadata.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from app.models import Base
> ```
>
> **En el cursor**
>
> ```python
> target_metadata = Base.metadata$0
> ```

### Definir upgrade y downgrade de una revisión · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Define los dos sentidos de un cambio de esquema.
>
> **Implementación**
>
> Completa por separado las operaciones de avance y sus inversas en la revisión.
>
> **Requisitos:** Alembic y una revisión existente; conservar sus identificadores y completar ambas operaciones.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> def upgrade():
>     ${1:pass}
>
>
> def downgrade():
>     ${2:pass}$0
> ```

### Crear una aplicación mínima · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Publica una aplicación ASGI con una ruta sencilla.
>
> **Implementación**
>
> Instancia FastAPI y declara el método y la ruta sobre la aplicación.
>
> **Requisitos:** FastAPI instalado; un servidor ASGI para ejecutar la aplicación.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from fastapi import FastAPI
> ```
>
> **En el cursor**
>
> ```python
> ${1:app} = FastAPI()
>
>
> @${1}.get("${2:/path}")
> def ${3:read_resource}():
>     return ${4:{\}}$0
> ```

### Definir un router y registrarlo · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Agrupa rutas bajo un prefijo común.
>
> **Implementación**
>
> Crea un APIRouter y regístralo en la aplicación con include_router.
>
> **Requisitos:** FastAPI y una aplicación existente.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from fastapi import APIRouter
> ```
>
> **En el cursor**
>
> ```python
> ${1:router} = APIRouter(prefix="${2:/prefix}")
> ${3:app}.include_router(${1})$0
> ```

### Recibir y validar un cuerpo JSON · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Valida la entrada JSON antes de procesar una petición.
>
> **Implementación**
>
> Declara el modelo y úsalo como tipo de entrada del endpoint.
>
> **Requisitos:** FastAPI, Pydantic y una aplicación existente.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from pydantic import BaseModel
> ```
>
> **En el cursor**
>
> ```python
> class ${1:Payload}(BaseModel):
>     ${2:field_name}: ${3:str}
>
>
> @${4:app}.post("${5:/path}")
> def ${6:create_resource}(payload: ${1}):
>     return payload$0
> ```

### Fixture reutilizable con pytest · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Comparte la preparación de datos entre pruebas.
>
> **Implementación**
>
> Decora una función proveedora y solicita la fixture por nombre en las pruebas.
>
> **Requisitos:** pytest instalado; colocar la fixture en el módulo de pruebas o en conftest.py.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import pytest
> ```
>
> **En el cursor**
>
> ```python
> @pytest.fixture
> def ${1:resource}():
>     return ${2:{\}}$0
> ```

### Prueba parametrizada con pytest · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Ejecuta una prueba con distintos pares de entrada y resultado.
>
> **Implementación**
>
> Pasa las filas de casos al decorador y compara el valor calculado.
>
> **Requisitos:** pytest instalado; las filas deben coincidir con los parámetros del test.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import pytest
> ```
>
> **En el cursor**
>
> ```python
> @pytest.mark.parametrize("value, expected", ${1:[(0, 0)]})
> def test_${2:behavior}(value, expected):
>     assert ${3:evaluate}(value) == expected$0
> ```

### Probar un endpoint con TestClient · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Ejercita una ruta FastAPI con una petición de prueba.
>
> **Implementación**
>
> Abre TestClient, consulta la ruta y comprueba el estado de la respuesta.
>
> **Requisitos:** FastAPI, httpx y una aplicación existente; usar un módulo de pruebas.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from fastapi.testclient import TestClient
> ```
>
> **En el cursor**
>
> ```python
> def test_${1:endpoint}():
>     with TestClient(${2:app}) as client:
>         response = client.get("${3:/path}")
>     assert response.status_code == ${4:200}$0
> ```

### Procesar archivos por lotes · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Repite una operación para cada archivo que coincide con un patrón.
>
> **Implementación**
>
> Recorre las rutas ordenadas, omite las que no son archivos e invoca el procesador.
>
> **Requisitos:** Biblioteca estándar de Python; completar los campos editables según el contexto.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from pathlib import Path
> ```
>
> **En el cursor**
>
> ```python
> for ${1:path} in sorted(Path("${2:directory}").glob("${3:*.txt}")):
>     if not ${1}.is_file():
>         continue
>     ${4:process_file}(${1})$0
> ```

### Crear una tarea periódica con sched · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Repite una tarea con una espera configurable.
>
> **Implementación**
>
> Programa la primera llamada y vuelve a agendarla después de que termine.
>
> **Requisitos:** La tarea debe retornar; el intervalo se cuenta desde el final de cada ejecución.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import sched
> import time
> ```
>
> **En el cursor**
>
> ```python
> scheduler = sched.scheduler(time.monotonic, time.sleep)
> interval = ${1:60}
>
>
> def run_periodically():
>     ${2:run_task}()
>     scheduler.enter(interval, 1, run_periodically)
>
>
> scheduler.enter(interval, 1, run_periodically)
> scheduler.run()$0
> ```

### Cargar una tabla desde Excel · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Carga una hoja de cálculo como tabla.
>
> **Implementación**
>
> Indica la ruta y la hoja que pandas debe leer.
>
> **Requisitos:** pandas y un motor compatible con el archivo, como openpyxl para XLSX.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import pandas as pd
> ```
>
> **En el cursor**
>
> ```python
> ${1:dataframe} = pd.read_excel("${2:path.xlsx}", sheet_name=${3:0})$0
> ```

### Unir dos tablas por clave · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Combina filas de dos DataFrames mediante una columna común.
>
> **Implementación**
>
> Especifica los dos objetos, la clave y la modalidad de unión.
>
> **Requisitos:** Dos DataFrames con la clave indicada; revisar si hay claves duplicadas.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:joined} = ${2:left_frame}.merge(
>     ${3:right_frame},
>     on="${4:key}",
>     how="${5:inner}",
> )$0
> ```

### Crear un arreglo · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Representa datos como un arreglo NumPy.
>
> **Implementación**
>
> Pasa los valores al constructor y guarda el arreglo resultante.
>
> **Requisitos:** NumPy e inputs compatibles con el tipo y forma del arreglo.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import numpy as np
> ```
>
> **En el cursor**
>
> ```python
> ${1:array} = np.array(${2:values})$0
> ```

### Cambiar dimensiones · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Cambia la organización dimensional de un arreglo.
>
> **Implementación**
>
> Pasa la forma deseada a reshape sin alterar la cantidad de elementos.
>
> **Requisitos:** Un arreglo NumPy; la nueva forma debe conservar el número de elementos.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:reshaped} = ${2:array}.reshape(${3:shape})$0
> ```

### Seleccionar elementos por máscara · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Conserva elementos de un arreglo que cumplen una condición.
>
> **Implementación**
>
> Indexa el arreglo con una máscara booleana compatible.
>
> **Requisitos:** Un arreglo NumPy y una máscara booleana de forma compatible.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:selected} = ${2:array}[${3:mask}]$0
> ```

### Resumir por eje · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Reduce un eje de un arreglo mediante una suma.
>
> **Implementación**
>
> Indica el eje que debe eliminarse durante la agregación.
>
> **Requisitos:** Un arreglo NumPy y un eje válido.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> ${1:summary} = ${2:array}.sum(axis=${3:0})$0
> ```

### Cargar CSV con pandas · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Carga un CSV como tabla para preparar un modelo.
>
> **Implementación**
>
> Indica la ruta y conserva el DataFrame que devuelve el lector.
>
> **Requisitos:** pandas y un archivo CSV con encabezados.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import pandas as pd
> ```
>
> **En el cursor**
>
> ```python
> ${1:dataframe} = pd.read_csv("${2:path.csv}")$0
> ```

### Separar características y objetivo · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Separa los predictores de la variable que debe aprender el modelo.
>
> **Implementación**
>
> Excluye la columna objetivo de X y úsala como y.
>
> **Requisitos:** Un DataFrame con la columna objetivo indicada.

> [!example] Vista previa
>
> **En el cursor**
>
> ```python
> target_column = "${1:target}"
> ${2:X} = ${3:dataframe}.drop(columns=[target_column])
> ${4:y} = ${3}[target_column]$0
> ```

### Separación de entrenamiento/prueba · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Separa las muestras antes de ajustar el modelo o cualquier preprocesamiento que aprenda de los datos.
>
> **Implementación**
>
> Configura la proporción y semilla; conserva la distribución de las clases mediante estratificación.
>
> **Requisitos:** Requiere scikit-learn, datos `X` e identidades de clase `y` alineadas, y suficientes ejemplos por clase. Ejemplo de clasificación con muestras independientes; no usar tal cual para series temporales.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from sklearn.model_selection import train_test_split
> ```
>
> **En el cursor**
>
> ```python
> ${1:X_train}, ${2:X_test}, ${3:y_train}, ${4:y_test} = train_test_split(
>     ${5:X},
>     ${6:y},
>     test_size=${7:0.2},
>     random_state=${8:42},
>     stratify=${6},
> )$0
> ```

### Regresión logística · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Ajusta un clasificador lineal a ejemplos etiquetados.
>
> **Implementación**
>
> Crea el modelo, fija un límite de iteraciones y llama a fit.
>
> **Requisitos:** scikit-learn, características numéricas y etiquetas; escalar cuando corresponda usando solo datos de entrenamiento.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from sklearn.linear_model import LogisticRegression
> ```
>
> **En el cursor**
>
> ```python
> ${1:model} = LogisticRegression(max_iter=${2:1000})
> ${1}.fit(${3:X_train}, ${4:y_train})$0
> ```

### Árbol de decisión · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Entrena un árbol de decisión para clasificación.
>
> **Implementación**
>
> Limita la profundidad del árbol y ajusta el estimador con las características y etiquetas.
>
> **Requisitos:** Requiere scikit-learn, características de entrenamiento y sus etiquetas de clase.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from sklearn.tree import DecisionTreeClassifier
> ```
>
> **En el cursor**
>
> ```python
> ${1:model} = DecisionTreeClassifier(
>     max_depth=${2:3},
>     random_state=${3:42},
> )
> ${1}.fit(${4:X_train}, ${5:y_train})$0
> ```

### Regresión lineal · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Ajusta una relación lineal a un objetivo continuo.
>
> **Implementación**
>
> Instancia el estimador y ajusta los coeficientes con los datos de entrenamiento.
>
> **Requisitos:** scikit-learn, características numéricas y objetivo continuo.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from sklearn.linear_model import LinearRegression
> ```
>
> **En el cursor**
>
> ```python
> ${1:model} = LinearRegression()
> ${1}.fit(${2:X_train}, ${3:y_train})$0
> ```

### Ridge · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Ajusta una regresión lineal con penalización sobre los coeficientes.
>
> **Implementación**
>
> Selecciona la intensidad de regularización y ajusta el modelo.
>
> **Requisitos:** scikit-learn y objetivo continuo; considerar el escalado dentro de un pipeline.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from sklearn.linear_model import Ridge
> ```
>
> **En el cursor**
>
> ```python
> ${1:model} = Ridge(alpha=${2:1.0})
> ${1}.fit(${3:X_train}, ${4:y_train})$0
> ```

### K-means · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Agrupa muestras por cercanía a centroides.
>
> **Implementación**
>
> Elige el número de grupos y ajusta el modelo a las características.
>
> **Requisitos:** scikit-learn y características numéricas; revisar escalas y número de grupos.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from sklearn.cluster import KMeans
> ```
>
> **En el cursor**
>
> ```python
> ${1:model} = KMeans(n_clusters=${2:3}, random_state=42)
> ${1}.fit(${3:X})$0
> ```

### Clasificación: precisión y F1 · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Resume aciertos de clase y equilibrio entre precisión y exhaustividad.
>
> **Implementación**
>
> Calcula ambas puntuaciones sobre predicciones alineadas y promedia por clase.
>
> **Requisitos:** scikit-learn y etiquetas alineadas; macro pondera las clases por igual.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from sklearn.metrics import precision_score, f1_score
> ```
>
> **En el cursor**
>
> ```python
> ${1:precision} = precision_score(
>     ${2:y_true}, ${3:y_pred}, average="macro", zero_division=0
> )
> ${4:f1} = f1_score(${2}, ${3}, average="macro", zero_division=0)$0
> ```

### Regresión: MAE y R² · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Mide el error absoluto y el ajuste de una regresión.
>
> **Implementación**
>
> Compara valores reales y predichos con MAE y R².
>
> **Requisitos:** scikit-learn, valores continuos alineados y al menos dos observaciones para R².

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from sklearn.metrics import mean_absolute_error, r2_score
> ```
>
> **En el cursor**
>
> ```python
> ${1:mae} = mean_absolute_error(${2:y_true}, ${3:y_pred})
> ${4:r_squared} = r2_score(${2}, ${3})$0
> ```

### Agrupamiento: silueta · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Estima si las muestras están bien separadas entre grupos.
>
> **Implementación**
>
> Pasa las características y las etiquetas de agrupamiento a la métrica.
>
> **Requisitos:** scikit-learn; usar el mismo espacio de características del agrupamiento y entre 2 y n − 1 grupos.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> from sklearn.metrics import silhouette_score
> ```
>
> **En el cursor**
>
> ```python
> ${1:score} = silhouette_score(${2:X}, ${3:labels})$0
> ```

### Matriz de confusión con seaborn · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Muestra dónde se confunden las clases.
>
> **Implementación**
>
> Construye la matriz con las etiquetas y visualiza el recuento por celda.
>
> **Requisitos:** Matplotlib, seaborn y scikit-learn; etiquetas reales y predichas alineadas.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import matplotlib.pyplot as plt
> import seaborn as sns
> from sklearn.metrics import confusion_matrix
> ```
>
> **En el cursor**
>
> ```python
> matrix = confusion_matrix(${1:y_true}, ${2:y_pred})
> _, ax = plt.subplots()
> sns.heatmap(matrix, annot=True, fmt="d", ax=ax)
> ax.set(xlabel="Predicted", ylabel="Actual")
> plt.show()$0
> ```

### Valores reales vs. predichos con Matplotlib · `[H✓]`

> [!info] Leyenda
> **Descripción**
>
> Visualiza la relación entre observaciones y estimaciones.
>
> **Implementación**
>
> Dibuja los valores en un gráfico de dispersión con los ejes identificados.
>
> **Requisitos:** Matplotlib y dos series numéricas alineadas.

> [!example] Vista previa
>
> **Inicio**
>
> ```python
> import matplotlib.pyplot as plt
> ```
>
> **En el cursor**
>
> ```python
> _, ax = plt.subplots()
> ax.scatter(${1:y_true}, ${2:y_pred})
> ax.set(xlabel="Actual", ylabel="Predicted")
> plt.show()$0
> ```
