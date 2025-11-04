# frozen_string_literal: true

require 'bigdecimal'

class Basket
  attr_reader :catalog, :items

  def initialize(catalog:, delivery_rule:, offers: [])
    @catalog = catalog
    @delivery_rule = delivery_rule
    @offers = offers
    @items = []
  end

  def add(product_code)
    @items << @catalog.find(product_code)
    self
  end

  def total
    subtotal = @items.sum(&:price)
    discount = @offers.sum { |offer| offer.apply(@items) }
    order_total = subtotal - discount
    
    order_total + @delivery_rule.calculate(order_total)
  end

  def clear
    @items.clear
    self
  end
end

