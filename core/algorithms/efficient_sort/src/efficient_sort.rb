# frozen_string_literal: true

module EfficientSort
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
  def self.quick_sort(arr)
    nil
  end

  def self.merge_sort(arr)
    nil
  end

  def self.heap_sort(arr)
    nil
  end

  def self.red_black_tree_sort(arr)
    nil
  end

  # Internal step helpers are accessible to the separate suite via reflection.
  def self.heap_build(arr)
    nil
  end

  def self.sift_down(arr, n, root)
    nil
  end

  def self.llrb_insert(node, value)
    nil
  end

  def self.append_in_order(node, result)
    nil
  end

  private_class_method :heap_build, :sift_down, :llrb_insert, :append_in_order
end
