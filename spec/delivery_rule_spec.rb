# frozen_string_literal: true

require 'spec_helper'
require 'delivery_rule'

RSpec.describe DeliveryRule do
  let(:delivery_rule) { described_class.default }

  describe '#calculate' do
    it 'charges $4.95 for orders under $50' do
      expect(delivery_rule.calculate(BigDecimal('30'))).to eq(BigDecimal('4.95'))
    end

    it 'charges $2.95 for orders between $50 and $90' do
      expect(delivery_rule.calculate(BigDecimal('60'))).to eq(BigDecimal('2.95'))
    end

    it 'charges nothing for orders $90 and above' do
      expect(delivery_rule.calculate(BigDecimal('90'))).to eq(BigDecimal('0'))
      expect(delivery_rule.calculate(BigDecimal('100'))).to eq(BigDecimal('0'))
    end
  end
end

