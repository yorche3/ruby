# frozen_string_literal: true

RSpec.describe EfficientSort do
  let(:cases) do
    {
      "unordered sequence" => [[12, 11, 13, 5, 6, 7], [5, 6, 7, 11, 12, 13]],
      "sequence with duplicates" => [[4, 10, 3, 5, 1, 4], [1, 3, 4, 4, 5, 10]],
      "all equal" => [[5, 5, 5], [5, 5, 5]],
      "ascending" => [[1, 2, 3, 4, 5], [1, 2, 3, 4, 5]],
      "reverse-ordered sequence" => [[9, 8, 7, 6, 5, 4], [4, 5, 6, 7, 8, 9]],
      "odd sized sequence" => [[3, 1, 2], [1, 2, 3]],
      "even sized sequence" => [[4, 2, 1, 3], [1, 2, 3, 4]],
      "sequence with negatives" => [[0, -5, 7, -2, 3], [-5, -2, 0, 3, 7]],
      "two elements unordered" => [[2, 1], [1, 2]],
      "two elements ordered" => [[1, 2], [1, 2]],
      "two equal elements" => [[1, 1], [1, 1]],
      "repeated negatives" => [[-1, 0, -1], [-1, -1, 0]],
      "single element" => [[1], [1]],
      "empty sequence" => [[], []]
    }
  end

  let(:in_place_algorithms) { %i[quick_sort heap_sort] }
  let(:copying_algorithms) { %i[merge_sort red_black_tree_sort] }
  let(:absent_input) { nil }
  let(:absent_distinct_inputs) { { "empty" => [], "zero" => [0], "minus one" => [-1] } }

  describe "sorting and ownership" do
    it "sorts every case with every algorithm" do
      (in_place_algorithms + copying_algorithms).each do |algorithm|
        cases.each do |case_name, (standard_input, standard_output)|
          input = standard_input.dup
          result = described_class.public_send(algorithm, input)

          expect(result).to eq(standard_output),
                            "#{algorithm} #{case_name}: sequence should be sorted ascending"
          expect(result.length).to eq(standard_input.length),
                                   "#{algorithm} #{case_name}: sequence should keep its length"
          expect(result.tally).to eq(standard_input.tally),
                                  "#{algorithm} #{case_name}: sequence should keep value frequencies"
        end
      end
    end

    it "keeps the input container for quick and heap sort" do
      in_place_algorithms.each do |algorithm|
        cases.each do |case_name, (standard_input, standard_output)|
          input = standard_input.dup
          result = described_class.public_send(algorithm, input)

          expect(result).to be(input),
                            "#{algorithm} #{case_name}: result should be the same container as the input"
          expect(input).to eq(standard_output),
                           "#{algorithm} #{case_name}: input should contain the sorted output"
        end
      end
    end

    it "preserves the input and returns a new container for merge and red-black sort" do
      copying_algorithms.each do |algorithm|
        cases.each do |case_name, (standard_input, _standard_output)|
          input = standard_input.dup
          result = described_class.public_send(algorithm, input)

          expect(input).to eq(standard_input),
                           "#{algorithm} #{case_name}: input should not be modified"
          expect(result).not_to be(input),
                                "#{algorithm} #{case_name}: result should be a different container"
        end
      end
    end

    it "returns absent for absent input, distinct from present sequences" do
      (in_place_algorithms + copying_algorithms).each do |algorithm|
        expect(described_class.public_send(algorithm, absent_input)).to be_nil,
                                                                         "#{algorithm} absent input: result should be absent"
        absent_distinct_inputs.each do |case_name, standard_input|
          result = described_class.public_send(algorithm, standard_input.dup)

          expect(result).not_to be_nil,
                                "#{algorithm} #{case_name}: present input should not yield absent"
          expect(result).to eq(standard_input),
                            "#{algorithm} #{case_name}: present input should be returned sorted"
        end
      end
    end
  end

  describe "heap invariants" do
    let(:heap_inputs) do
      {
        "even size" => [4, 2, 1, 3, 9, 7],
        "odd size" => [12, 11, 13, 5, 6, 7, 1],
        "left child only" => [3, 1, 2, 5],
        "duplicates and negatives" => [0, -5, 7, -2, 3, 7, -5]
      }
    end

    def heap_property?(arr, size)
      (0...size).all? do |parent|
        [2 * parent + 1, 2 * parent + 2].all? { |child| child >= size || arr[parent] >= arr[child] }
      end
    end

    def sorted_suffix_ok?(arr, size)
      suffix = arr[size..]
      suffix == suffix.sort && (size.zero? || suffix.empty? || arr[0...size].max <= suffix.first)
    end

    it "satisfies parent >= children after build and after each extraction" do
      heap_inputs.each do |case_name, standard_input|
        arr = standard_input.dup
        described_class.send(:heap_build, arr)

        expect(arr.tally).to eq(standard_input.tally),
                             "#{case_name}: build should keep value frequencies"
        expect(heap_property?(arr, arr.length)).to be(true),
                                                   "#{case_name}: build should leave parent >= children"

        (arr.length - 1).downto(1) do |last|
          arr[0], arr[last] = arr[last], arr[0]
          described_class.send(:sift_down, arr, last, 0)

          expect(heap_property?(arr, last)).to be(true),
                                               "#{case_name}: extraction to #{last} should keep parent >= children"
          expect(sorted_suffix_ok?(arr, last)).to be(true),
                                                  "#{case_name}: extraction to #{last} should keep a sorted suffix >= prefix"
        end
        expect(arr).to eq(standard_input.sort),
                       "#{case_name}: final extraction should leave sorted values"
      end
    end
  end

  describe "red-black tree invariants" do
    let(:tree_inputs) do
      {
        "left rotation" => [1, 2],
        "right rotation and colors" => [3, 2, 1],
        "combined rotations" => [3, 1, 2],
        "propagation" => [1, 2, 3, 4, 5, 6, 7],
        "reverse propagation" => [7, 6, 5, 4, 3, 2, 1],
        "counters" => [2, 2, 1, 3, 2]
      }
    end

    def insert_value(root, value)
      new_root = described_class.send(:llrb_insert, root, value)
      expect(new_root).not_to be_nil, "llrb_insert of #{value} should return a root node"
      new_root.color = :black
      new_root
    end

    # Returns [black_height, count_sum] while asserting structure.
    def check_node(node, low, high, case_name)
      return [1, 0] if node.nil?

      expect(low.nil? || node.key > low).to be(true),
                                            "#{case_name}: key #{node.key} should exceed ancestor lower bound"
      expect(high.nil? || node.key < high).to be(true),
                                              "#{case_name}: key #{node.key} should be below ancestor upper bound"
      expect(node.count).to be > 0, "#{case_name}: count of #{node.key} should be positive"
      [node.left, node.right].each do |child|
        next unless node.color == :red && child

        expect(child.color).to eq(:black), "#{case_name}: red node #{node.key} should not have a red child"
      end
      expect(node.right.nil? || node.right.color == :black).to be(true),
                                                               "#{case_name}: node #{node.key} should not have a red right link"

      left_height, left_sum = check_node(node.left, low, node.key, case_name)
      right_height, right_sum = check_node(node.right, node.key, high, case_name)
      expect(left_height).to eq(right_height),
                             "#{case_name}: node #{node.key} should have equal black heights"
      [left_height + (node.color == :black ? 1 : 0), left_sum + right_sum + node.count]
    end

    it "keeps the invariants after every completed insertion" do
      tree_inputs.each do |case_name, standard_input|
        root = nil
        standard_input.each_with_index do |value, index|
          root = insert_value(root, value)

          expect(root.color).to eq(:black), "#{case_name}: root should be black after inserting #{value}"
          _height, sum = check_node(root, nil, nil, "#{case_name} step #{index + 1}")
          expect(sum).to eq(index + 1),
                         "#{case_name} step #{index + 1}: counters should sum to the insertions"
        end
      end
    end

    it "counts duplicates in a single node" do
      root = nil
      [2, 2, 1, 3, 2].each { |value| root = insert_value(root, value) }
      found = [root, root.left, root.right].compact.find { |node| node.key == 2 }

      expect(found).not_to be_nil, "counters: key 2 should be a single node near the root"
      expect(found.count).to eq(3), "counters: key 2 should have count 3"
    end

    it "emits the keys in order with their multiplicity" do
      tree_inputs.each do |case_name, standard_input|
        root = nil
        standard_input.each { |value| root = insert_value(root, value) }
        result = []
        described_class.send(:append_in_order, root, result)

        expect(result).to eq(standard_input.sort),
                          "#{case_name}: in-order emission should be sorted with duplicates"
      end
    end
  end
end
