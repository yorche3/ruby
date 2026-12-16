# frozen_string_literal: true

# efficient_sort — Quick, Merge, Heap y árbol rojo-negro LLRB 2-3.
#
# Especificación: docs/core/algorithms/08_Efficient_Sort.md
# Guía por familias: docs/implementations/08_Efficient_Sort.md
#
# Contrato: recibe un Array de enteros (con negativos, cero y duplicados) y
# devuelve sus valores en orden ascendente conservando todas las repeticiones.
# `nil` es la entrada ausente y se devuelve `nil`; el array vacío es una salida
# presente, distinguible de `nil`. No hay excepciones de validación y no se
# delega el ordenamiento ni el árbol en la biblioteca estándar (`Array#sort` no
# se usa en ninguna de las cuatro funciones).
#
# Propiedad y mutación (V1 dinámico, familia F2):
#   quick_sort y heap_sort ordenan in-place y devuelven el MISMO Array.
#   merge_sort y red_black_tree_sort devuelven un Array NUEVO y no modifican la
#   entrada, ni siquiera con 0 o 1 elemento.
#
# Superficie de prueba (Vía B): `heap_build`, `sift_down`, `llrb_insert` y
# `append_in_order` son métodos privados que la suite invoca con `send`.
module EfficientSort
  # Nodo propio del módulo: clave, multiplicidad positiva de la clave, color
  # del enlace entrante y los dos hijos. LLRB no necesita enlaces al padre y no
  # se importa ningún Node de los módulos 06/07.
  class Node
    attr_accessor :key, :count, :color, :left, :right

    def initialize(value)
      @key = value
      @count = 1
      @color = :red
      @left = nil
      @right = nil
    end
  end
  private_constant :Node

  # Array<Integer> or nil -> Array<Integer> or nil.
  # Quick and heap mutate their input; merge and tree return a new array.

  # --- Quick Sort -----------------------------------------------------------
  # Hoare con pivote en el índice central. Devuelve el mismo Array ordenado;
  # O(n log n) promedio, O(n²) peor, O(log n) de pila.

  def self.quick_sort(arr)
    return nil if arr.nil?

    high = arr.length - 1
    return arr if high < 1

    quick_sort_help(arr, 0, high)
    arr
  end

  # Se itera sobre la partición mayor y se recurre sobre la menor, para que la
  # pila quede acotada por O(log n) aun en el peor caso.
  def self.quick_sort_help(arr, low, high)
    while low < high
      p = partition(arr, low, high)
      if p - low < high - p - 1
        quick_sort_help(arr, low, p)
        low = p + 1
      else
        quick_sort_help(arr, p + 1, high)
        high = p
      end
    end
  end

  # Hoare: devuelve una frontera `p` con `low <= p < high`, no la posición final
  # del pivote. El pivote se elige de nuevo en cada subproblema y su valor no
  # cambia durante la partición.
  def self.partition(arr, low, high)
    pivot = arr[low + ((high - low) / 2)]
    i = low
    j = high
    loop do
      i += 1 while i < high && arr[i] < pivot
      j -= 1 while j > low && arr[j] > pivot
      return j if i >= j

      arr[i], arr[j] = arr[j], arr[i]
      i += 1
      j -= 1
    end
  end

  # --- Merge Sort -----------------------------------------------------------
  # Top-down con fusión manual. Devuelve un Array nuevo; O(n log n) siempre,
  # O(n) de memoria auxiliar. Estable: en caso de empate gana la izquierda.

  def self.merge_sort(arr)
    return nil if arr.nil?
    return arr.dup if arr.length <= 1

    mid = arr.length / 2
    left = merge_sort(arr[0, mid])
    right = merge_sort(arr[mid, arr.length - mid])
    merge(left, right)
  end

  def self.merge(left, right)
    result = Array.new(left.length + right.length, 0)
    i = 0
    j = 0
    k = 0
    while i < left.length && j < right.length
      if left[i] <= right[j]
        result[k] = left[i]
        i += 1
      else
        result[k] = right[j]
        j += 1
      end
      k += 1
    end
    while i < left.length
      result[k] = left[i]
      i += 1
      k += 1
    end
    while j < right.length
      result[k] = right[j]
      j += 1
      k += 1
    end
    result
  end

  # --- Heap Sort ------------------------------------------------------------
  # Max-heap plano sobre el propio Array (acceso y escritura O(1) reales).
  # Ordena in-place y devuelve el mismo Array; O(n log n) peor, O(1) auxiliar.

  def self.heap_sort(arr)
    return nil if arr.nil?

    n = arr.length
    return arr if n <= 1

    heap_build(arr)
    last = n - 1
    while last > 0
      arr[0], arr[last] = arr[last], arr[0]
      sift_down(arr, last, 0)
      last -= 1
    end
    arr
  end

  # Construcción bottom-up del max-heap: O(n). Devuelve el mismo Array, o `nil`
  # si la entrada es ausente.
  def self.heap_build(arr)
    return nil if arr.nil?

    n = arr.length
    i = n / 2
    while i > 0
      i -= 1
      sift_down(arr, n, i)
    end
    arr
  end

  # `sift_down(arr, n, root)` restaura el max-heap sobre el prefijo `[0, n)`.
  # Precondición: `0 <= root < n <= arr.length`; si no se cumple devuelve `nil`
  # sin mutar el array. Iterativo (sin pila) y O(log n).
  def self.sift_down(arr, n, root)
    return nil if arr.nil? || !n.is_a?(Integer) || !root.is_a?(Integer)
    return nil unless n <= arr.length && root >= 0 && root < n

    half = n / 2
    while root < half
      largest = root
      left = 2 * root + 1
      largest = left if arr[left] > arr[largest]
      largest = left + 1 if left + 1 < n && arr[left + 1] > arr[largest]
      break if largest == root

      arr[root], arr[largest] = arr[largest], arr[root]
      root = largest
    end
    arr
  end

  # --- Árbol rojo-negro LLRB (2-3) ------------------------------------------
  # Inserta cada valor, ennegrece la raíz tras cada inserción completa y emite
  # in-order. Devuelve un Array nuevo; O(n log d) de tiempo (d claves distintas)
  # y O(d + n) de memoria entre árbol y salida.

  def self.red_black_tree_sort(arr)
    return nil if arr.nil?

    root = nil
    arr.each do |value|
      root = llrb_insert(root, value)
      root.color = :black
    end
    result = []
    append_in_order(root, result)
    result
  end

  # `is_red(NIL)` es falso y nunca se leen campos de `NIL`.
  def self.red?(node)
    !node.nil? && node.color == :red
  end

  # Inserción LLRB de referencia: recursiva, sin enlaces al padre. Devuelve la
  # raíz del subárbol, que puede ser roja; ennegrecer la raíz corresponde a la
  # inserción completa (`red_black_tree_sort` o la suite).
  def self.llrb_insert(node, value)
    return Node.new(value) if node.nil?

    if value < node.key
      node.left = llrb_insert(node.left, value)
    elsif value > node.key
      node.right = llrb_insert(node.right, value)
    else
      node.count += 1
    end
    node = rotate_left(node) if red?(node.right) && !red?(node.left)
    node = rotate_right(node) if red?(node.left) && red?(node.left.left)
    flip_colors(node) if red?(node.left) && red?(node.right)
    node
  end

  # Rotación izquierda: el enlace rojo derecho sube y se convierte en el
  # izquierdo; el color se transfiere entre enlaces.
  def self.rotate_left(node)
    child = node.right
    node.right = child.left
    child.left = node
    child.color = node.color
    node.color = :red
    child
  end

  # Rotación derecha: el enlace rojo izquierdo sube y se convierte en el
  # derecho.
  def self.rotate_right(node)
    child = node.left
    node.left = child.right
    child.right = node
    child.color = node.color
    node.color = :red
    child
  end

  # Cambio de colores: el nodo pasa a rojo y sus dos hijos rojos a negros.
  # Presupone ambos hijos presentes y rojos, como garantiza `llrb_insert`.
  def self.flip_colors(node)
    node.color = opposite(node.color)
    node.left.color = opposite(node.left.color)
    node.right.color = opposite(node.right.color)
  end

  def self.opposite(color)
    color == :red ? :black : :red
  end

  # Emisión in-order: O(n), porque `<<` es O(1) amortizado y cada clave se
  # escribe `count` veces. No concatena listas completas.
  def self.append_in_order(node, result)
    return result if node.nil?

    append_in_order(node.left, result)
    node.count.times { result << node.key }
    append_in_order(node.right, result)
    result
  end

  private_class_method :heap_build, :sift_down, :llrb_insert, :append_in_order,
                       :quick_sort_help, :partition, :merge, :red?,
                       :rotate_left, :rotate_right, :flip_colors, :opposite
end
