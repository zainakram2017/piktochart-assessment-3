# frozen_string_literal: true

require 'spec_helper'
require 'basket'
require 'product_catalog'
require 'delivery_rule'
require 'offers/buy_one_get_one_half_price'

RSpec.describe Basket do
  let(:catalog) { ProductCatalog.default }
  let(:delivery_rule) { DeliveryRule.default }
  let(:offers) { [Offers::BuyOneGetOneHalfPrice.new(product_code: 'R01')] }
  let(:basket) { described_class.new(catalog: catalog, delivery_rule: delivery_rule, offers: offers) }

  describe '#total' do
    it 'calculates total for B01, G01' do
      basket.add('B01').add('G01')
      expect(basket.total).to eq(BigDecimal('37.85'))
    end

    it 'calculates total for R01, R01 with half price offer' do
      basket.add('R01').add('R01')
      expect(basket.total).to eq(BigDecimal('54.37'))
    end

    it 'calculates total for R01, G01' do
      basket.add('R01').add('G01')
      expect(basket.total).to eq(BigDecimal('60.85'))
    end

    it 'calculates total for B01, B01, R01, R01, R01' do
      basket.add('B01').add('B01').add('R01').add('R01').add('R01')
      expect(basket.total).to eq(BigDecimal('98.27'))
    end
  end

  describe '#add' do
    it 'adds product to basket' do
      basket.add('B01')
      expect(basket.items.size).to eq(1)
      expect(basket.items.first.code).to eq('B01')
    end

    it 'raises error for invalid product code' do
      expect { basket.add('INVALID') }.to raise_error(ArgumentError)
    end
  end

  describe '#clear' do
    it 'removes all items from basket' do
      basket.add('B01').add('G01')
      basket.clear
      expect(basket.items).to be_empty
    end
  end
end

