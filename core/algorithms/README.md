# 🚀 Algoritmos Puros / Algorithms Pure — Ruby

Implementaciones de la [Fase 1 — Algoritmos Puros](https://yorche3.github.io/programming_languages/ROADMAP/#fase-1--algoritmos-puros--algorithms-pure-) en **Ruby**: ordenamientos elementales, estructuras de datos propias, ordenamientos óptimos y distribuidos, y búsqueda.

Los módulos de esta fase trabajan sobre **arrays mutables**: unos ordenan *in-place* y devuelven el mismo array y otros devuelven un array nuevo; la entrada ausente se representa con `nil` (no se lanzan excepciones) y el array vacío es `[]`. `efficient_sort` añade además la superficie de prueba de la Vía A: helpers privados que la suite invoca con `send`.

**EN:** The modules of this phase work on **mutable arrays**: some sort *in-place* and return the same array, others return a new array; absent input is represented by `nil` (no exceptions are raised) and the empty array is `[]`. `efficient_sort` also adds the Path A test surface: private helpers the suite calls with `send`.

---

## 📂 Módulos / Modules

| Módulo | Especificación | Enfoque | Tests | Estado |
|--------|---------------|---------|:-----:|:------:|
| [`naive_sort/`](naive_sort/) | [05_Naive_Sort](https://yorche3.github.io/programming_languages/core/algorithms/05_Naive_Sort/) | `bundle exec rspec` (RSpec + Bundler) | 24 | ✅ |
| [`data_structures_basics/`](data_structures_basics/) | [06_Data_Structures_Basics](https://yorche3.github.io/programming_languages/core/algorithms/06_Data_Structures_Basics/) | `bundle exec rspec` (RSpec + Bundler) | 4 | ✅ |
| [`data_structures_advanced/`](data_structures_advanced/) | [07_Data_Structures_Advanced](https://yorche3.github.io/programming_languages/core/algorithms/07_Data_Structures_Advanced/) | `bundle exec rspec` (RSpec + Bundler) | 23 | ✅ |
| [`efficient_sort/`](efficient_sort/) | [08_Efficient_Sort](https://yorche3.github.io/programming_languages/core/algorithms/08_Efficient_Sort/) | `bundle exec rspec` (RSpec + Bundler) | 8 | ✅ |

---

## 📁 Estructura / Structure

```text
algorithms/
├── naive_sort/                  # 05_Naive_Sort
│   ├── .gitignore               # Ignora .bundle/, vendor/bundle/ y Gemfile.lock
│   ├── .rspec                   # --default-path test, --pattern "**/*_tests.rb"
│   ├── Gemfile                  # Gema rspec
│   ├── src/
│   │   └── naive_sort.rb        # Módulo NaiveSort: 3 métodos
│   ├── test/
│   │   └── naive_sort_tests.rb  # 3 ejemplos × 8 casos
│   └── README.md
├── data_structures_basics/      # 06_Data_Structures_Basics
    ├── .rspec                   # --require spec_helper
    ├── Gemfile                  # Configuración Bundler referenciando gemspec
    ├── Gemfile.lock             # Versiones fijadas de gemas
    ├── Rakefile                 # Tareas Rake (:spec)
    ├── data_structures_basics.gemspec # Metadatos de la gema
    ├── lib/
    │   ├── data_structures_basics.rb # Punto de entrada principal
    │   └── data_structures_basics/
    │       ├── node.rb          # Celda enlazada compartida
    │       ├── linked_list.rb   # Lista simplemente enlazada
    │       ├── stack.rb         # Pila LIFO independiente
    │       ├── queue.rb         # Cola FIFO independiente
    │       └── version.rb       # Versión del módulo
    ├── spec/
    │   ├── spec_helper.rb       # Configuración RSpec
    │   ├── node_spec.rb         # 1 ejemplo
    │   ├── linked_list_spec.rb  # 1 ejemplo
    │   ├── stack_spec.rb        # 1 ejemplo
    │   └── queue_spec.rb        # 1 ejemplo
    ├── src/
    │   └── data_structures_basics.rb # Puente de compatibilidad
    └── README.md
├── data_structures_advanced/    # 07_Data_Structures_Advanced
    ├── .gitignore               # Ignora .bundle/, vendor/bundle/ y Gemfile.lock
    ├── .rspec                   # --require spec_helper
    ├── Gemfile                  # Configuración Bundler referenciando gemspec
    ├── Gemfile.lock             # Versiones fijadas de gemas
    ├── Rakefile                 # Tareas Rake (:spec)
    ├── data_structures_advanced.gemspec # Metadatos de la gema
    ├── lib/
    │   ├── data_structures_advanced.rb # Punto de entrada principal
    │   └── data_structures_advanced/
    │       ├── binary_tree.rb   # Árbol binario de búsqueda
    │       ├── graph.rb         # Grafo dirigido con registro enlazado
    │       ├── graph_node.rb    # Nodo de grafo con lista de vecinos
    │       ├── node.rb          # Clase base Node con valor
    │       └── tree_node.rb     # Nodo de árbol binario
    ├── spec/
    │   ├── binary_tree_spec.rb  # 7 ejemplos
    │   ├── graph_spec.rb        # 11 ejemplos
    │   ├── spec_helper.rb       # Configuración RSpec
    │   └── tree_node_spec.rb    # 5 ejemplos
    ├── src/
    │   └── data_structures_advanced.rb # Puente de compatibilidad
    └── README.md
└── efficient_sort/              # 08_Efficient_Sort
    ├── .gitignore               # Ignora .bundle/, vendor/bundle/ y Gemfile.lock
    ├── .rspec                   # --default-path test, --pattern "**/*_tests.rb"
    ├── Gemfile                  # Configuración Bundler referenciando gemspec
    ├── Gemfile.lock             # Versiones resueltas localmente; no se versiona
    ├── efficient_sort.gemspec   # Metadatos, require_paths = ["src"] y rspec ~> 3.13
    ├── src/
    │   └── efficient_sort.rb    # Módulo EfficientSort: 4 operaciones y Node propio
    ├── test/
    │   ├── efficient_sort_tests.rb # 8 ejemplos: orden, heap y árbol
    │   └── spec_helper.rb       # Configuración RSpec
    └── README.md
```

---

## 🛠️ Patrón común / Common Pattern

| Característica | Descripción |
|---------------|-------------|
| **Runtime** | Ruby 3.0+ (en este entorno, 3.4.3 con RVM); intérprete directo de los `.rb` |
| **CLI** | `bundle exec rspec`, ejecutado desde la raíz del proyecto |
| **Andamiaje** | ✅ Estructura manual (`mkdir -p src test` + `bundle init`) o estructura de gema con `.gemspec` |
| **Framework de tests** | RSpec declarado en el `Gemfile` (`gem 'rspec', '~> 3.13'`), instalado con `bundle install` |
| **Runner** | RSpec descubre `test/**/*_tests.rb` o `spec/**/*_spec.rb`; no hay `run_tests.rb` |
| **Separación** | `src/` (módulo) ↔ `test/` (suites), o `lib/` ↔ `spec/` con puente en `src/` |
| **Módulo fuente** | Clases/módulos idiomáticos bajo namespace `DataStructuresAdvanced`, `DataStructuresBasics`, `NaiveSort` o `EfficientSort` |
| **API** | Métodos orientados a objetos o funciones de módulo, según especificación; `efficient_sort` añade la superficie de prueba de la Vía A (`heap_build`, `sift_down`, `llrb_insert`, `append_in_order`), privada e invocada con `send` |
| **Naming** | `snake_case` idéntico al de la especificación (`selection_sort`, `quick_sort`), con convenciones de métodos Ruby (`empty?`) |
| **Mutabilidad** | Arrays/estructuras mutables: quick y heap ordenan *in-place* y devuelven el mismo array; merge y rojo-negro devuelven un array nuevo sin tocar la entrada |
| **Nulabilidad** | `nil` como entrada ausente, como enlace ausente de un nodo y como resultado sin valor; `data_structures_basics` conserva el centinela `-1` que exige su propia especificación (06) y el resto de módulos, `efficient_sort` incluido, no usan códigos numéricos de éxito/fallo (`[]` es una salida presente) |
| **Mensajes de aserción** | RSpec `expect(...).to eq(...)` o aserciones contextuales de comportamiento |
| **Verificación estática** | `ruby -w -c <archivo>` → `Syntax OK` sin warnings; los módulos no declaran linter |
| **Artefactos** | `.bundle/`, `vendor/bundle/` y `Gemfile.lock` — ignorados por `.gitignore` |
| **Particularidades** | Enlace manual de celdas `Node` y nodo propio del árbol rojo-negro (clave, contador, color, hijos), sin delegar en colecciones estándar de Ruby |

---

## 🚀 Compilación rápida / Quick Build

```bash
# Naive Sort Tests
cd naive_sort
bundle install
bundle exec rspec

# Data Structures Basics Tests
cd ../data_structures_basics
bundle install
bundle exec rspec

# Data Structures Advanced Tests
cd ../data_structures_advanced
bundle install
bundle exec rspec

# Efficient Sort Tests
cd ../efficient_sort
bundle install
bundle exec rspec
```

---

## ▶️ Siguiente / Next

👉 Continúa con los módulos pendientes de esta fase en el [Roadmap](https://yorche3.github.io/programming_languages/ROADMAP/).

👉 Continue with the pending modules of this phase in the [Roadmap](https://yorche3.github.io/programming_languages/ROADMAP/).

---

*[← Volver a Core](../README.md)*

*🌐 [github.com/yorche3/programming_languages](https://github.com/yorche3/programming_languages) · [GitHub Pages](https://yorche3.github.io/programming_languages/)*
