# frozen_string_literal: true

require_relative 'base_offer'
require 'bigdecimal'

module Offers
  class BuyOneGetOneHalfPrice < BaseOffer
    def initialize(product_code:)
      @product_code = product_code
    end

    def apply(items)
      target_items = items.select { |item| item.code == @product_code }
      return BigDecimal('0') if target_items.count < 2

      discounted_count = target_items.count / 2
      discount_per_item = (target_items.first.price / 2).round(2)
      
      discount_per_item * discounted_count
    end
  end
end

