# frozen_string_literal: true

module Offers
  class BaseOffer
    def apply(items)
      raise NotImplementedError
    end
  end
end

