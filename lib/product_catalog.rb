# frozen_string_literal: true

require_relative 'product'

class ProductCatalog
  def initialize(products)
    @products = products.each_with_object({}) { |p, h| h[p.code] = p }
  end

  def find(code)
    @products.fetch(code) { raise ArgumentError, "Product '#{code}' not found" }
  end

  def all
    @products.values
  end

  def self.default
    new([
      Product.new(code: 'R01', name: 'Red Widget', price: 32.95),
      Product.new(code: 'G01', name: 'Green Widget', price: 24.95),
      Product.new(code: 'B01', name: 'Blue Widget', price: 7.95)
    ])
  end
end

