# frozen_string_literal: true

require 'bigdecimal'

class DeliveryRule
  def initialize(rules)
    @rules = rules.sort_by { |rule| rule[:threshold] }
  end

  def calculate(order_total)
    applicable_rule = @rules.find { |rule| order_total < rule[:threshold] }
    applicable_rule ? applicable_rule[:cost] : BigDecimal('0')
  end

  def self.default
    new([
      { threshold: BigDecimal('50'), cost: BigDecimal('4.95') },
      { threshold: BigDecimal('90'), cost: BigDecimal('2.95') }
    ])
  end
end

