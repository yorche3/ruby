# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "efficient_sort"
  spec.version       = "0.1.0"
  spec.authors       = ["yorche3"]
  spec.email         = ["hyaoki123@gmail.com"]
  spec.summary       = "Efficient comparison sorting: quick, merge, heap and red-black tree"
  spec.license       = "GPL-3.0-or-later"
  spec.required_ruby_version = ">= 3.0"
  spec.files         = Dir["src/**/*.rb"]
  spec.require_paths = ["src"]

  spec.add_development_dependency "rspec", "~> 3.13"
end
