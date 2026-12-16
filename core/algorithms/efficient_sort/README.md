# Efficient Sort — Ruby

Implementación de la especificación [08_Efficient_Sort](../../../../docs/core/algorithms/08_Efficient_Sort.md) en **Ruby**, con **RSpec** como framework de pruebas y **Bundler** para resolver la dependencia de desarrollo.

**ES:** Un `module` sin estado (`EfficientSort`) con cuatro ordenamientos manuales — Quick (Hoare, pivote central), Merge (top-down), Heap (max-heap plano) y árbol rojo-negro LLRB 2-3 con contador de duplicados. No se usa `Array#sort` ni ninguna otra rutina de ordenamiento de la biblioteca estándar en `src/`.

**EN:** A stateless `module` (`EfficientSort`) with four manual sorts — Quick (Hoare, middle pivot), Merge (top-down), Heap (flat max-heap), and a counted LLRB 2-3 red-black tree. Neither `Array#sort` nor any other standard-library sorting routine is used in `src/`.

---

## 📂 Archivos y estructura / Files & Structure

| Archivo / Directory | Propósito / Purpose |
|---|---|
| [`src/efficient_sort.rb`](src/efficient_sort.rb) | Módulo `EfficientSort`: las cuatro operaciones del contrato, el `Node` propio y los helpers privados de paso e inserción. / `EfficientSort` module: the four contract operations, the module's own `Node`, and private step/insertion helpers. |
| [`test/efficient_sort_tests.rb`](test/efficient_sort_tests.rb) | Suite RSpec agregada: ordenamiento y propiedad, invariantes del heap e invariantes del árbol. / Aggregate RSpec suite: sorting and ownership, heap invariants, and tree invariants. |
| [`test/spec_helper.rb`](test/spec_helper.rb) | Carga la gema y desactiva el *monkey patching* de RSpec. / Loads the gem and disables RSpec monkey patching. |
| [`efficient_sort.gemspec`](efficient_sort.gemspec) | Manifiesto: metadatos, `require_paths = ["src"]` y dependencia `rspec ~> 3.13`. / Manifest: metadata, `require_paths = ["src"]`, and the `rspec ~> 3.13` dependency. |
| [`Gemfile`](Gemfile) | Configuración de Bundler que delega en el `.gemspec`. / Bundler configuration delegating to the `.gemspec`. |
| [`Gemfile.lock`](Gemfile.lock) | Versiones resueltas localmente; no se versiona (ver `.gitignore`). / Locally resolved versions; not versioned (see `.gitignore`). |
| [`.rspec`](.rspec) | Formato `documentation`, ruta `test/`, patrón `**/*_tests.rb` y `--require spec_helper`. / `documentation` format, `test/` path, `**/*_tests.rb` pattern, and `--require spec_helper`. |
| [`.gitignore`](.gitignore) | Excluye `.bundle/`, `vendor/bundle/` y `Gemfile.lock`. / Excludes `.bundle/`, `vendor/bundle/`, and `Gemfile.lock`. |

```text
efficient_sort/
├── .gitignore
├── .rspec
├── Gemfile
├── Gemfile.lock
├── README.md
├── efficient_sort.gemspec
├── src/
│   └── efficient_sort.rb
└── test/
    ├── efficient_sort_tests.rb
    └── spec_helper.rb
```

**ES:** Desviación de ubicación: la especificación propone `src/efficient_sort.ext`, `test/efficient_sort_test.ext` y `test/run_tests.ext`. Aquí solo cambia la extensión (`.rb`), la suite usa el sufijo plural `_tests.rb` que ya emplea `numbers/` y **no existe `run_tests.rb`**: `.rspec` fija `--default-path test` y `--pattern "**/*_tests.rb"`, de modo que `bundle exec rspec` descubre y agrega todos los grupos.

**EN:** Location deviation: the specification proposes `src/efficient_sort.ext`, `test/efficient_sort_test.ext`, and `test/run_tests.ext`. Only the extension changes here (`.rb`); the suite uses the plural `_tests.rb` suffix already used by `numbers/`, and there is **no `run_tests.rb`**: `.rspec` sets `--default-path test` and `--pattern "**/*_tests.rb"`, so `bundle exec rspec` discovers and aggregates every group.

## 🛠️ Enfoque y construcción / Approach & Build

**ES:** El proyecto se creó a mano con el layout mínimo de una gema Ruby: código en `src/` (en lugar de `lib/`, porque la especificación exige `src/`), pruebas en `test/` y manifiesto `.gemspec`. El módulo sigue el patrón sin estado de `numbers`: métodos de módulo `EfficientSort.quick_sort(...)`, sin instancias ni estado compartido entre llamadas. Los helpers internos se ocultan con `private_class_method`.

**EN:** The project was created by hand with a minimal Ruby gem layout: code in `src/` (instead of `lib/`, because the specification requires `src/`), tests in `test/`, and a `.gemspec` manifest. The module follows the stateless pattern of `numbers`: module methods `EfficientSort.quick_sort(...)`, with no instances and no state shared between calls. Internal helpers are hidden with `private_class_method`.

### Inicialización / Initialization

```bash
bundle install
```

## 📄 Configuración clave / Key Configuration

**ES:** `efficient_sort.gemspec` declara `spec.files = Dir["src/**/*.rb"]` y `spec.require_paths = ["src"]`, de modo que `require "efficient_sort"` resuelve contra `src/`. La única dependencia es de desarrollo (`rspec ~> 3.13`); no hay dependencias de ejecución. `.rspec` aporta el runner y `Gemfile` enlaza con el manifiesto.

**EN:** `efficient_sort.gemspec` declares `spec.files = Dir["src/**/*.rb"]` and `spec.require_paths = ["src"]`, so `require "efficient_sort"` resolves against `src/`. The only dependency is a development one (`rspec ~> 3.13`); there are no runtime dependencies. `.rspec` provides the runner and `Gemfile` links to the manifest.

```ruby
spec.name          = "efficient_sort"
spec.version       = "0.1.0"
spec.required_ruby_version = ">= 3.0"
spec.files         = Dir["src/**/*.rb"]
spec.require_paths = ["src"]

spec.add_development_dependency "rspec", "~> 3.13"
```

## 🚀 Compilación y ejecución / Build & Run

```bash
# Verificación de sintaxis y carga con warnings / Syntax check and warning-enabled load
ruby -w -c src/efficient_sort.rb
ruby -w -c test/efficient_sort_tests.rb
ruby -w -c test/spec_helper.rb
ruby -w -Isrc -e 'require "efficient_sort"'

# Ejecución de pruebas con RSpec / Run tests with RSpec
bundle exec rspec
```

**Salida real / Actual output:**

```text
$ ruby -w -c src/efficient_sort.rb
Syntax OK
$ ruby -w -c test/efficient_sort_tests.rb
Syntax OK
$ ruby -w -c test/spec_helper.rb
Syntax OK
$ ruby -w -Isrc -e 'require "efficient_sort"'
(ninguna salida: sin warnings / no output: no warnings)

$ bundle exec rspec
EfficientSort
  sorting and ownership
    sorts every case with every algorithm
    keeps the input container for quick and heap sort
    preserves the input and returns a new container for merge and red-black sort
    returns absent for absent input, distinct from present sequences
  heap invariants
    satisfies parent >= children after build and after each extraction
  red-black tree invariants
    keeps the invariants after every completed insertion
    counts duplicates in a single node
    emits the keys in order with their multiplicity

Finished in 0.00484 seconds (files took 0.06372 seconds to load)
8 examples, 0 failures
```

**ES:** No hay compilación: Ruby 3.4.3 interpreta el archivo. La carga con `-w` no emite warnings.

**EN:** There is no build step: Ruby 3.4.3 interprets the file. Loading with `-w` emits no warnings.

## 🧠 Algoritmos y operaciones / Algorithms & Operations

| Operación / Operation | Entrada → salida / Input → output | Complejidad / Complexity | Notas / Notes |
|---|---|---|---|
| `EfficientSort.quick_sort(arr)` | `Array<Integer> \| nil → Array<Integer> \| nil` | $O(n \log n)$ promedio / average, $O(n^2)$ peor / worst; pila $O(\log n)$ / stack | Hoare, pivote en el índice central; **in-place**, devuelve el mismo `Array`. Itera la partición mayor y recurre la menor. / Hoare, middle-index pivot; **in-place**, returns the same `Array`. Iterates the larger partition and recurses on the smaller one. |
| `EfficientSort.merge_sort(arr)` | `Array<Integer> \| nil → Array<Integer> \| nil` | $O(n \log n)$ en todos los casos / in all cases; memoria viva $O(n)$ / peak memory | Top-down; devuelve un `Array` **nuevo** y no altera la entrada. Estable: en empate gana la izquierda. / Top-down; returns a **new** `Array` and does not modify the input. Stable: left wins ties. |
| `EfficientSort.heap_sort(arr)` | `Array<Integer> \| nil → Array<Integer> \| nil` | $O(n \log n)$ peor / worst; auxiliar $O(1)$ | Max-heap plano sobre el propio `Array`, `sift_down` iterativo; **in-place**, devuelve el mismo `Array`. / Flat max-heap over the `Array` itself, iterative `sift_down`; **in-place**, returns the same `Array`. |
| `EfficientSort.red_black_tree_sort(arr)` | `Array<Integer> \| nil → Array<Integer> \| nil` | Construcción $O(n \log(d+1))$, emisión $\Theta(n)$ | LLRB 2-3 con contador por clave; devuelve un `Array` **nuevo** y no altera la entrada. / Counted LLRB 2-3; returns a **new** `Array` and does not modify the input. |
| `heap_build(arr)` *(superficie de prueba / test surface)* | `Array<Integer> → Array<Integer> \| nil` | $O(n)$ | Construcción bottom-up sobre la copia de prueba; `nil` si la entrada es ausente. / Bottom-up build over the test copy; `nil` when input is absent. |
| `sift_down(arr, n, root)` *(superficie de prueba / test surface)* | `Array, Integer, Integer → Array \| nil` | $O(\log n)$ | Restaura el max-heap en `[0, n)`; devuelve `nil` sin mutar si falla `0 <= root < n <= arr.length`. / Restores the max-heap on `[0, n)`; returns `nil` without mutating when `0 <= root < n <= arr.length` fails. |

**ES:** `d` es el número de claves distintas y `n` el de valores insertados. Quick y heap comparten la misma referencia de entrada; merge y árbol siempre devuelven un contenedor distinto, incluso para `[]` y `[x]`. `absent` se representa con `nil` y nunca con un código numérico.

**EN:** `d` is the number of distinct keys and `n` the number of inserted values. Quick and heap share the input reference; merge and the tree always return a different container, even for `[]` and `[x]`. `absent` is represented by `nil`, never by a numeric code.

### Quick Sort: separar antes de ordenar / Separate before sorting

**ES:** El pivote no fija posiciones: solo separa valores menores y mayores. La partición de Hoare mantiene un prefijo con valores `<= pivot`, un sufijo con valores `>= pivot` y una región pendiente entre ambos; los dos índices avanzan también en igualdad, así que los duplicados no bloquean el proceso. La invariante es que, al cruzarse los índices, no queda región pendiente; el valor devuelto `p` es una **frontera** (`low <= p < high`), no la posición final del pivote. Por eso `quick_sort_help` recurre en `[low, p]` y `[p+1, high]`. Termina porque cada subproblema es estrictamente menor, y la recursión solo sobre la partición menor acota la pila a $O(\log n)$ aunque el tiempo siga siendo $O(n^2)$ en el peor caso.

**EN:** The pivot fixes no positions: it only separates smaller and larger values. Hoare's partition keeps a prefix with values `<= pivot`, a suffix with values `>= pivot`, and a pending region between them; both indices advance even on equality, so duplicates cannot stall the process. The invariant is that once the indices cross, no pending region remains; the returned value `p` is a **boundary** (`low <= p < high`), not the pivot's final position. Hence `quick_sort_help` recurses on `[low, p]` and `[p+1, high]`. It terminates because every subproblem is strictly smaller, and recursing only on the smaller partition bounds the stack to $O(\log n)$ even though time remains $O(n^2)$ in the worst case.

**ES:** Ejemplo trazado con el código: `[2, 3, 1]` elige el pivote `3` en el índice `1`; tras intercambiar `3` y `1` queda `[2, 1, 3]` y la partición devuelve `p = 1` (`[2, 1 | 3]`). La frontera no es el pivote. El subproblema `[2, 1]` vuelve a particionar y produce `[1, 2]`; el resultado es `[1, 2, 3]` sin fusión, porque todo lo izquierdo es `<=` todo lo derecho.

**EN:** Worked example from the code: `[2, 3, 1]` chooses pivot `3` at index `1`; after swapping `3` and `1` it becomes `[2, 1, 3]` and the partition returns `p = 1` (`[2, 1 | 3]`). The boundary is not the pivot. The subproblem `[2, 1]` partitions again and yields `[1, 2]`; the result is `[1, 2, 3]` with no merge, because everything on the left is `<=` everything on the right.

### Merge Sort: ordenar antes de unir / Sort before joining

**ES:** Merge divide por tamaño hasta piezas trivialmente ordenadas y resuelve **unir dos secuencias ya ordenadas**. Entre las dos cabezas, la menor es el mínimo pendiente global, porque cada cabeza es el mínimo de su parte. La invariante de fusión: la salida escrita está ordenada y contiene exactamente los elementos consumidos. Tomar la izquierda en igualdad conserva el orden relativo de apariciones iguales (estabilidad). La división por mitades da $\log_2 n$ niveles con $O(n)$ trabajo cada uno, de modo que el tiempo es $O(n \log n)$ en todos los casos; la salida auxiliar evita desplazar elementos pendientes a cambio de memoria lineal.

**EN:** Merge divides by size until pieces are trivially ordered, then solves **joining two already sorted sequences**. Between the two heads, the smaller one is the global remaining minimum, since each head is its part's minimum. The merge invariant: the written output is ordered and contains exactly the consumed items. Choosing the left head on equality preserves the relative order of equal occurrences (stability). Halving yields $\log_2 n$ levels with $O(n)$ work each, so time is $O(n \log n)$ in all cases; auxiliary output avoids shifting pending items at the cost of linear memory.

**ES:** Ejemplo trazado: `[4, 1, 3, 2]` se parte en `[4, 1]` y `[3, 2]`; cada mitad se ordena en `[1, 4]` y `[2, 3]`; `merge` elige `1`, `2`, `3` y `4`. La implementación copia con `dup` y `arr[0, mid]`/`arr[mid, ...]`, así que la memoria viva máxima es $O(n)$ y la asignación acumulada por niveles es $O(n \log n)$.

**EN:** Worked example: `[4, 1, 3, 2]` splits into `[4, 1]` and `[3, 2]`; each half sorts to `[1, 4]` and `[2, 3]`; `merge` chooses `1`, `2`, `3`, then `4`. The implementation copies with `dup` and `arr[0, mid]`/`arr[mid, ...]`, so peak live memory is $O(n)$ and cumulative per-level allocation is $O(n \log n)$.

### Heap Sort: conservar solo el orden necesario / Retain only the needed order

**ES:** Un heap no ordena todos los valores entre sí: garantiza que cada padre de un max-heap sea `>=` sus hijos, y por transitividad la raíz es el máximo. El árbol es **completo**, así que se guarda implícitamente en el `Array` con hijos `2i + 1` y `2i + 2` (acceso y escritura $O(1)$ reales). `sift_down` recibe subárboles hijos que ya son heaps; si el padre es menor que el **mayor** de sus hijos, intercambiarlos repara ese nivel y deja el posible defecto solo más abajo. La construcción empieza en los últimos padres y cuesta $O(n)$ porque la mayoría de los nodos son hojas.

**EN:** A heap does not order all values against one another: it ensures every max-heap parent is `>=` its children, and by transitivity the root is the maximum. The tree is **complete**, so it is stored implicitly in the `Array` at child indices `2i + 1` and `2i + 2` (real $O(1)$ access and updates). `sift_down` receives child subtrees that are already heaps; if the parent is smaller than its **larger** child, swapping them repairs that level and leaves any defect only below. Building starts at the last parents and costs $O(n)$ because most nodes are leaves.

**ES:** Al ordenar, la raíz máxima se intercambia con el último elemento activo y el heap se reduce. La invariante es «prefijo heap, sufijo ordenado, todo valor del prefijo `<=` todo valor del sufijo». Ejemplo trazado: `[2, 1, 3]` se construye como `[3, 1, 2]`; la primera extracción deja `[2, 1 | 3]` y la segunda `[1 | 2, 3]`. Cada extracción cuesta $O(\log n)$ y hay $n - 1$, total $O(n \log n)$. No se usa in-order: el heap `[3, 1, 2]` daría `1, 3, 2`.

**EN:** While sorting, the maximum root is swapped with the last active item and the heap shrinks. The invariant is “heap prefix, sorted suffix, every prefix value `<=` every suffix value.” Worked example: `[2, 1, 3]` builds to `[3, 1, 2]`; the first extraction leaves `[2, 1 | 3]` and the second `[1 | 2, 3]`. Each extraction costs $O(\log n)$ and there are $n - 1$, totaling $O(n \log n)$. In-order is not used: heap `[3, 1, 2]` would yield `1, 3, 2`.

### Rojo-negro LLRB: ordenar enlaces sin formar una cadena / Order links without forming a chain

**ES:** Un ABB impone orden entre subárboles, pero una entrada creciente puede formar una cadena. LLRB 2-3 interpreta un enlace rojo izquierdo como dos nodos binarios unidos en un nodo lógico de dos claves; los enlaces negros separan esos nodos. Insertar en rojo conserva la altura negra y puede crear temporalmente un enlace derecho rojo o dos rojos consecutivos; las tres reparaciones los normalizan: rotar izquierda sube el enlace derecho, rotar derecha reorganiza dos rojos izquierdos y cambiar colores divide el nodo lógico temporal y propaga la reparación. Al cerrar cada inserción se pinta negra la raíz. La invariante final: raíz negra, sin rojo-rojo, sin enlace rojo derecho, igual altura negra en todos los caminos y orden ABB en todo el subárbol.

**EN:** A BST imposes subtree ordering, but increasing input can form a chain. LLRB 2-3 treats a red left link as two binary nodes joined into a logical two-key node; black links separate those nodes. Inserting red preserves black height and may temporarily create a red right link or two consecutive reds; the three repairs normalize them: left rotation lifts the right link, right rotation reorganizes two left reds, and color flipping splits the temporary logical node and propagates the repair. Each completed insertion blackens the root. Final invariant: black root, no red-red links, no red right link, equal black height on every path, and BST order over the whole subtree.

**ES:** Cada clave distinta crea un `Node` con `key`, `count` (multiplicidad positiva), `color`, `left` y `right`; un duplicado solo incrementa `count`. Ejemplo trazado: insertar `1` deja raíz negra `1`; insertar `2` crea un enlace derecho rojo y la rotación izquierda produce raíz negra `2` con hijo izquierdo rojo `1`; insertar `3` deja raíz negra `2` con dos hijos negros. Reinsertar `2` incrementa su contador. La emisión in-order escribe `count` copias de cada clave, cuesta $\Theta(n)$ y, por inducción sobre los subárboles, devuelve la secuencia ordenada con todas las apariciones. Construir cuesta $O(n \log(d+1))$; con $n$ valores y $d$ claves hay $O(d)$ nodos.

**EN:** Each distinct key creates a `Node` with `key`, `count` (positive multiplicity), `color`, `left`, and `right`; a duplicate only increments `count`. Worked example: inserting `1` leaves black root `1`; inserting `2` creates a red right link and left rotation yields black root `2` with red left child `1`; inserting `3` leaves black root `2` with two black children. Reinserting `2` increments its count. In-order emission writes `count` copies of each key, costs $\Theta(n)$, and by induction over subtrees returns the sorted sequence with every occurrence. Building costs $O(n \log(d+1))$; with $n$ values and $d$ keys there are $O(d)$ nodes.

## 🧩 Decisiones de diseño / Design decisions

| Decisión / Decision | Alternativa considerada / Alternative | Razón / Reason |
|---|---|---|
| Hoare con pivote central, tal como el pseudocódigo / Hoare with a middle pivot, as in the pseudocode | Lomuto | Hoare no mueve el pivote a su posición final y su frontera encaja con la recursión del contrato; Lomuto obliga a excluir el pivote y a cambiar los límites. / Hoare does not move the pivot to its final position and its boundary matches the contract recursion; Lomuto requires excluding the pivot and changing the bounds. |
| Recurrir sobre la partición menor e iterar sobre la mayor / Recurse on the smaller partition, iterate on the larger | Recursión simple en ambas partes / Plain recursion on both parts | Acota la pila a $O(\log n)$ sin cambiar el tiempo; la alternativa puede apilar $O(n)$ llamadas. / Bounds the stack to $O(\log n)$ without changing time; the alternative can stack $O(n)$ calls. |
| Merge top-down con `merge` manual / Top-down merge with a manual `merge` | Merge bottom-up | Es la referencia de la especificación y mantiene la estabilidad con `<=`; bottom-up se documenta como alternativa del lector. / It is the specification reference and keeps stability with `<=`; bottom-up is documented as a reader alternative. |
| `sift_down` iterativo / Iterative `sift_down` | `sift_down` recursivo | Mantiene el auxiliar en $O(1)$ y evita depender de la profundidad de la pila. / Keeps auxiliary space at $O(1)$ and avoids depending on stack depth. |
| `Node` mutable propio (V1) / Own mutable `Node` (V1) | Árbol persistente V2 u Okasaki | Ruby es dinámico y mutable (familia F2); el árbol es interno a una llamada y no se comparte entre operaciones. / Ruby is dynamic and mutable (family F2); the tree is internal to one call and is not shared across operations. |
| `nil` como `absent` / `nil` as `absent` | `Option`/`Maybe` o representación etiquetada / `Option`/`Maybe` or a tagged representation | `nil` es la ausencia nativa de Ruby y es distinguible de `[]`, `[0]` y `[-1]`; no hace falta envoltorio. / `nil` is Ruby's native absence and is distinguishable from `[]`, `[0]`, and `[-1]`; no wrapper is needed. |
| Una suite agregada en un archivo con tres grupos / One aggregate suite file with three groups | Varias suites o archivos por algoritmo / Separate suites or files per algorithm | Los casos válidos e inválidos comparten contrato y el runner ya descubre `**/*_tests.rb`; separar por algoritmo duplicaría los mismos datos. / Valid and invalid cases share the contract and the runner already discovers `**/*_tests.rb`; splitting per algorithm would duplicate the same data. |

## 🔀 Adaptaciones idiomáticas / Idiomatic adaptations

| Especificación / Specification | Adaptación / Adaptation | Justificación / Justification |
|---|---|---|
| `src/efficient_sort.ext` | `src/efficient_sort.rb` | Solo cambia la extensión al lenguaje; la carpeta `src/` se conserva. / Only the extension changes to the language; the `src/` folder is kept. |
| `test/efficient_sort_test.ext` y `test/run_tests.ext` | `test/efficient_sort_tests.rb` y `.rspec` | RSpec descubre la suite con `--pattern "**/*_tests.rb"` y propaga los fallos al proceso; el sufijo plural ya lo usa `numbers/`. / RSpec discovers the suite with `--pattern "**/*_tests.rb"` and propagates failures to the process; the plural suffix is already used by `numbers/`. |
| `container efficient_sort` con procedimientos / `container efficient_sort` with procedures | `module EfficientSort` con métodos `self.` | Ruby expresa colecciones de procedimientos sin estado como módulos con métodos de módulo. / Ruby expresses stateless procedure collections as modules with module methods. |
| `absent` conceptual | `nil` | Ausencia nativa, distinta de una secuencia vacía presente; se comprueba con `arr.nil?`, no por *truthiness*. / Native absence, distinct from a present empty sequence; checked with `arr.nil?`, not by truthiness. |
| `Node.init(value)` | `Node.new(value)` y `initialize` | Mecanismo idiomático de construcción de instancias en Ruby. / Idiomatic Ruby instance construction mechanism. |
| Acceso a campos del nodo / Node field access | `attr_accessor :key, :count, :color, :left, :right` | Accesores y mutadores estándar sin prefijos `get_`/`set_`. / Standard accessors and mutators without `get_`/`set_` prefixes. |
| `RED` / `BLACK` | Símbolos `:red` / `:black` | Valores ligeros e inmutables para el color del enlace. / Lightweight immutable values for the link color. |
| `copy_sequence(arr)` | `arr.dup` y `Array.new(size, 0)` | Copia del contenedor y salida preasignada con coste lineal. / Container copy and preallocated output with linear cost. |
| `swap(arr, i, j)` | Asignación múltiple `arr[i], arr[j] = arr[j], arr[i]` | Intercambio atómico idiomático sobre `Array` mutable. / Idiomatic atomic swap on a mutable `Array`. |
| Ayudas de verificación (Vía A) / Verification helpers (Path A) | `heap_build`, `sift_down`, `llrb_insert`, `append_in_order` privados; la suite los invoca con `send` | Ruby permite a las pruebas inspeccionar símbolos internos del módulo, así que se usa la Vía A y no se añade una API pública de inspección. / Ruby lets tests inspect internal module symbols, so Path A is used and no public inspection API is added. |

## 🚨 Indicadores de fallo / Failure indicators

| Operación / Operation | Situación de fallo / Failure situation | Indicador / Indicator | Ejemplo / Example |
|---|---|---|---|
| `quick_sort` | Entrada ausente / Absent input | `nil` | `EfficientSort.quick_sort(nil)` → `nil` |
| `merge_sort` | Entrada ausente / Absent input | `nil` | `EfficientSort.merge_sort(nil)` → `nil` |
| `heap_sort` | Entrada ausente / Absent input | `nil` | `EfficientSort.heap_sort(nil)` → `nil` |
| `red_black_tree_sort` | Entrada ausente / Absent input | `nil` | `EfficientSort.red_black_tree_sort(nil)` → `nil` |
| `heap_build` | Entrada ausente / Absent input | `nil` | `EfficientSort.send(:heap_build, nil)` → `nil` |
| `sift_down` | Límites inválidos (`n > arr.length`, `root < 0`, `root >= n`, argumentos no enteros) / Invalid bounds | `nil`, sin mutar el array / without mutating the array | `EfficientSort.send(:sift_down, [1], 1, 0)` → `nil` |

**ES:** `nil` representa solo ausencia; nunca es un estado de éxito/fallo booleano ni `-1`. El vacío válido es `[]` (presente), no `nil`. Las operaciones no lanzan excepciones de validación.

**EN:** `nil` represents absence only; it is never a boolean success/failure state nor `-1`. A valid empty result is `[]` (present), not `nil`. The operations raise no validation exceptions.

## ✅ Cobertura de pruebas / Test coverage

**ES:** Trazabilidad `unidad/variante → casos aplicables → grupo lógico → archivo/suite → runner`: las cuatro operaciones comparten los casos de la especificación en `test/efficient_sort_tests.rb` (grupo *sorting and ownership*), el heap añade su grupo de invariantes y el árbol LLRB el suyo. El runner es `bundle exec rspec` con `.rspec`; un fallo en cualquier grupo hace fallar el proceso.

**EN:** Traceability `unit/variant → applicable cases → logical group → file/suite → runner`: the four operations share the specification cases in `test/efficient_sort_tests.rb` (*sorting and ownership* group), the heap adds its invariant group, and the LLRB tree its own. The runner is `bundle exec rspec` with `.rspec`; a failure in any group fails the process.

| Caso de la especificación / Specification case | Cubierto / Covered | Prueba / Test | Notas / Notes |
|---|---|:--:|---|
| Secuencia desordenada / Unordered sequence | Sí / Yes | `test/efficient_sort_tests.rb:6`, `:29` | Los cuatro algoritmos; orden, longitud y frecuencias. / All four algorithms; order, length, and frequencies. |
| Secuencia con duplicados / Sequence with duplicates | Sí / Yes | `test/efficient_sort_tests.rb:7`, `:29` | Conserva las dos apariciones de `4`. / Keeps both occurrences of `4`. |
| Todos iguales / All equal | Sí / Yes | `test/efficient_sort_tests.rb:8`, `:29` | Caso límite de la partición Hoare. / Hoare partition edge case. |
| Ascendente / Ascending | Sí / Yes | `test/efficient_sort_tests.rb:9`, `:29` | Entrada ya ordenada. / Already sorted input. |
| Secuencia ordenada inversamente / Reverse-ordered sequence | Sí / Yes | `test/efficient_sort_tests.rb:10`, `:29` | Entrada inversa. / Reversed input. |
| Secuencias de tamaño impar y par / Odd and even sized sequences | Sí / Yes | `test/efficient_sort_tests.rb:11-12`, `:29` | `[3, 1, 2]` y `[4, 2, 1, 3]`. / `[3, 1, 2]` and `[4, 2, 1, 3]`. |
| Secuencia con negativos / Sequence with negatives | Sí / Yes | `test/efficient_sort_tests.rb:13`, `:29` | Comparación usual de enteros con `-5 < -2 < 0`. / Ordinary integer comparison with `-5 < -2 < 0`. |
| Dos elementos / Two elements | Sí / Yes | `test/efficient_sort_tests.rb:14-16`, `:29` | `[2, 1]`, `[1, 2]` y `[1, 1]`. / `[2, 1]`, `[1, 2]`, and `[1, 1]`. |
| Negativos repetidos / Repeated negatives | Sí / Yes | `test/efficient_sort_tests.rb:17`, `:29` | `[-1, 0, -1]`. |
| Un solo elemento y vacía / Single element and empty | Sí / Yes | `test/efficient_sort_tests.rb:18-19`, `:29` | Incluye identidad en quick/heap y contenedor nuevo en merge/árbol. / Includes identity for quick/heap and a new container for merge/tree. |
| Entrada ausente, distinta de vacío presente / Absent input, distinct from present empty | Sí / Yes | `test/efficient_sort_tests.rb:73-87` | `nil` frente a `[]`, `[0]` y `[-1]`. / `nil` versus `[]`, `[0]`, and `[-1]`. |
| Ordenamiento y propiedad / Sorting and ownership | Sí / Yes | `test/efficient_sort_tests.rb:29-71` | Quick/heap conservan la identidad; merge/árbol no mutan y devuelven otro contenedor. / Quick/heap keep identity; merge/tree do not mutate and return another container. |
| Invariantes del heap tras construir y en cada extracción / Heap invariants after build and each extraction | Sí / Yes | `test/efficient_sort_tests.rb:89-133` | `padre >= hijos`, prefijo `<=` sufijo, sufijo ordenado; tamaños pares e impares. / `parent >= children`, prefix `<=` suffix, sorted suffix; even and odd sizes. |
| Invariantes del árbol tras cada inserción completa / Tree invariants after every completed insertion | Sí / Yes | `test/efficient_sort_tests.rb:135-209` | Orden ABB con límites, raíz negra, sin rojo-rojo, sin enlace rojo derecho, igual altura negra, contadores y emisión. / BST order with bounds, black root, no red-red, no red right link, equal black height, counts, and emission. |

## ⚠️ Limitaciones conocidas / Known limitations

| Limitación / Limitation | Impacto / Impact | Alternativa o plan / Workaround or plan |
|---|---|---|
| Pivote central determinista / Deterministic middle pivot | Quick conserva $O(n^2)$ en el peor caso, como advierte la especificación. / Quick keeps $O(n^2)$ in the worst case, as the specification warns. | Mediana de tres o pivote aleatorio son alternativas del lector; no se añaden para no cambiar el contrato. / Median-of-three or random pivots are reader alternatives; they are not added to avoid changing the contract. |
| `Gemfile.lock` no versionado / `Gemfile.lock` not versioned | La versión exacta de RSpec no queda fijada en el repositorio. / The exact RSpec version is not pinned in the repository. | La restricción `~> 3.13` del `.gemspec` acota la resolución; el runner sigue siendo `bundle exec rspec`. / The `.gemspec`'s `~> 3.13` constraint bounds resolution; the runner remains `bundle exec rspec`. |
| Sin `Rakefile` / No `Rakefile` | No hay tarea `rake spec` como en las bases. / There is no `rake spec` task as in the references. | `.rspec` y `bundle exec rspec` cubren la ejecución; la especificación no exige Rake. / `.rspec` and `bundle exec rspec` cover execution; the specification does not require Rake. |

## 📝 Notas de implementación / Implementation Notes

- **ES:** Dominio: `Array` de `Integer` (negativos, cero y duplicados). No se validan tipos ajenos; el contrato solo exige comprobar la ausencia antes de leer tamaño o contenido.
  **EN:** Domain: `Array` of `Integer` (negatives, zero, and duplicates). Foreign types are not validated; the contract only requires checking absence before reading size or contents.
- **ES:** Mutación y propiedad: `quick_sort` y `heap_sort` ordenan **in-place** y devuelven el mismo `Array`; `merge_sort` y `red_black_tree_sort` no tocan la entrada y devuelven un `Array` nuevo, incluso con `[]` o `[x]`. Se verificó con `equal?` en la suite y en la revisión de código.
  **EN:** Mutation and ownership: `quick_sort` and `heap_sort` sort **in-place** and return the same `Array`; `merge_sort` and `red_black_tree_sort` leave the input untouched and return a new `Array`, even for `[]` or `[x]`. Verified with `equal?` in the suite and in code review.
- **ES:** Ausencia: `nil` es la ausencia nativa y se comprueba con `arr.nil?`; no se usa *truthiness*, que confundiría `[]`, `0` y los negativos con la ausencia.
  **EN:** Absence: `nil` is native absence and is checked with `arr.nil?`; truthiness is not used, since it would confuse `[]`, `0`, and negatives with absence.
- **ES:** Recursión: `merge_sort` baja $\log_2 n$ niveles y `llrb_insert` $O(\log(d+1))$; `quick_sort_help` recurre solo la partición menor y deja la mayor en el bucle, de modo que la pila queda acotada por $O(\log n)$. Ruby no garantiza TCO, pero ninguna de estas profundidades es lineal.
  **EN:** Recursion: `merge_sort` goes $\log_2 n$ levels deep and `llrb_insert` $O(\log(d+1))$; `quick_sort_help` recurses only on the smaller partition and keeps the larger one in the loop, bounding the stack to $O(\log n)$. Ruby does not guarantee TCO, but none of these depths is linear.
- **ES:** Memoria: `sift_down` es iterativo y no usa pila; merge asigna slices por nivel (asignación acumulada $O(n \log n)$, memoria viva $O(n)$); el árbol usa $O(d)$ nodos más la salida $O(n)$. La recolección de basura libera nodos y buffers sin intervención manual.
  **EN:** Memory: `sift_down` is iterative and uses no stack; merge allocates slices per level (cumulative allocation $O(n \log n)$, peak live memory $O(n)$); the tree uses $O(d)$ nodes plus the $O(n)$ output. Garbage collection releases nodes and buffers without manual intervention.
- **ES:** `Node` es propio, privado (`private_constant :Node`) y no se importa de los módulos 06/07. El heap usa nodos implícitos en el `Array`, no este `Node`.
  **EN:** `Node` is module-owned, private (`private_constant :Node`), and is not imported from modules 06/07. The heap uses implicit nodes in the `Array`, not this `Node`.
- **ES:** Superficie de prueba (Vía A): `heap_build`, `sift_down`, `llrb_insert` y `append_in_order` son privados; la suite los invoca con `send`. La comprobación de invariantes (límites de ancestros, colores, alturas negras y contadores) vive en `test/`, no en un booleano opaco dentro de `src/`.
  **EN:** Test surface (Path A): `heap_build`, `sift_down`, `llrb_insert`, and `append_in_order` are private; the suite invokes them with `send`. Invariant checking (ancestor bounds, colors, black heights, and counts) lives in `test/`, not in an opaque boolean inside `src/`.
- **ES:** `sift_down` valida `0 <= root < n <= arr.length` antes de mutar y devuelve `nil` si la llamada es inválida; no hay otras llamadas públicas inválidas que ocultar como éxito.
  **EN:** `sift_down` validates `0 <= root < n <= arr.length` before mutating and returns `nil` for an invalid call; no other invalid public calls are hidden as success.
- **ES:** No se delega el ordenamiento: `src/` no llama a `Array#sort`, `sort_by` ni a ninguna rutina de la biblioteca estándar. La suite usa `sort` solo para calcular valores esperados en las comprobaciones de invariantes.
  **EN:** Sorting is not delegated: `src/` calls neither `Array#sort`, `sort_by`, nor any standard-library routine. The suite uses `sort` only to compute expected values in the invariant checks.
- **ES:** Organización de pruebas: un archivo con tres grupos (`sorting and ownership`, `heap invariants`, `red-black tree invariants`); cada caso usa entradas aisladas con `dup` y el runner agrega todos los grupos.
  **EN:** Test organization: one file with three groups (`sorting and ownership`, `heap invariants`, `red-black tree invariants`); every case uses isolated inputs with `dup` and the runner aggregates all groups.
- **ES:** Documentación: los enlaces a `docs/` son relativos a la raíz del monorepo (`../../../../docs/…`), donde vive la documentación compartida; el repositorio `ruby` no contiene esa carpeta, así que resuelven en el checkout del monorepo, igual que en el resto de lenguajes.
  **EN:** Documentation: links to `docs/` are relative to the monorepo root (`../../../../docs/…`), where the shared documentation lives; the `ruby` repository does not contain that folder, so they resolve in the monorepo checkout, as in every other language.

**ES:** Este proyecto también está implementado en otros lenguajes. Explora el repositorio principal para consultar las demás versiones.

**EN:** This project is also implemented in other languages. Explore the main repository to see the other versions.

## 🔍 Checklist de validación / Validation checklist

- [x] **ES:** La suite nativa se ejecutó y su salida real está copiada en este README. / **EN:** The native suite ran and its real output is copied in this README.
- [x] **ES:** _Algoritmos y operaciones_ incluye explicación teórica (idea, invariantes, terminación, coste) y ejemplo razonado. / **EN:** _Algorithms & Operations_ includes theoretical explanation (idea, invariants, termination, cost) and a worked example.
- [x] **ES:** Cada caso de la especificación tiene su fila en _Cobertura de pruebas_. / **EN:** Every specification case has its row in _Test coverage_.
- [x] **ES:** Cada desviación del pseudocódigo, representación o ubicación esperada está en _Adaptaciones idiomáticas_. / **EN:** Every deviation from pseudocode, representation, or expected location is in _Idiomatic adaptations_.
- [x] **ES:** Cada operación con fallo posible y coste real/mutabilidad está en _Indicadores de fallo_ y _Algoritmos y operaciones_. / **EN:** Every fallible operation and actual cost/mutability is in _Failure indicators_ and _Algorithms & Operations_.
- [x] **ES:** No hay rutas absolutas del autor, credenciales ni salidas inventadas. / **EN:** There are no author absolute paths, credentials, or invented outputs.
- [x] **ES:** Los enlaces relativos resuelven dentro del repositorio y el documento es bilingüe. / **EN:** Relative links resolve inside the repository and the document is bilingual.
- [x] **ES:** Ninguna sección repite en bloque lo que ya dice la especificación. / **EN:** No section copies the specification verbatim.

## 📚 Referencias / References

| Tipo / Kind | Referencia / Reference |
|---|---|
| Especificación / Specification | [`08_Efficient_Sort.md`](../../../../docs/core/algorithms/08_Efficient_Sort.md) |
| Guía por familias / Family guide | [`08_Efficient_Sort.md`](../../../../docs/implementations/08_Efficient_Sort.md) |
| Primera base del lenguaje / First language reference | `data_structures_basics` — [`../data_structures_basics/README.md`](../data_structures_basics/README.md) |
| Segunda base del lenguaje / Second language reference | `numbers` — [`../../foundations/numbers/README.md`](../../foundations/numbers/README.md) |
| Guía de inicialización / Initialisation guide | [`00_Project_Initialization_Guide.md`](../../../../docs/core/00_Project_Initialization_Guide.md) |
| Adaptaciones idiomáticas / Idiomatic adaptations | [`AGENT_Template.md`](../../../../docs/AGENT_Template.md) |
| Validación de la documentación / Documentation validation | [`WORKFLOW.md`](../../../../docs/WORKFLOW.md) |
| Documentación oficial del lenguaje / Language official docs | [Ruby Documentation](https://docs.ruby-lang.org/en/) |
