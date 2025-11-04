# frozen_string_literal: true

require 'spec_helper'
require 'product_catalog'

RSpec.describe ProductCatalog do
  let(:catalog) { described_class.default }

  describe '#find' do
    it 'finds product by code' do
      product = catalog.find('R01')
      expect(product.code).to eq('R01')
      expect(product.name).to eq('Red Widget')
      expect(product.price).to eq(BigDecimal('32.95'))
    end

    it 'raises error for unknown product code' do
      expect { catalog.find('INVALID') }.to raise_error(ArgumentError, /not found/)
    end
  end

  describe '#all' do
    it 'returns all products' do
      products = catalog.all
      expect(products.size).to eq(3)
      expect(products.map(&:code)).to contain_exactly('R01', 'G01', 'B01')
    end
  end
end

