# frozen_string_literal: true

require 'spec_helper'
require 'offers/buy_one_get_one_half_price'
require 'product'

RSpec.describe Offers::BuyOneGetOneHalfPrice do
  let(:offer) { described_class.new(product_code: 'R01') }
  let(:red_widget) { Product.new(code: 'R01', name: 'Red Widget', price: 32.95) }
  let(:green_widget) { Product.new(code: 'G01', name: 'Green Widget', price: 24.95) }

  describe '#apply' do
    it 'returns zero discount for single item' do
      items = [red_widget]
      expect(offer.apply(items)).to eq(BigDecimal('0'))
    end

    it 'applies 50% discount to second item' do
      items = [red_widget, red_widget]
      discount = offer.apply(items)
      expect(discount).to eq(BigDecimal('16.48'))
    end

    it 'applies discount to every second item' do
      items = [red_widget, red_widget, red_widget]
      discount = offer.apply(items)
      expect(discount).to eq(BigDecimal('16.48'))
    end

    it 'does not apply to other products' do
      items = [green_widget, green_widget]
      expect(offer.apply(items)).to eq(BigDecimal('0'))
    end
  end
end

