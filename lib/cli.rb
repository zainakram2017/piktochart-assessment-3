# frozen_string_literal: true

require_relative 'basket'
require_relative 'product_catalog'
require_relative 'delivery_rule'
require_relative 'offers/buy_one_get_one_half_price'

class CLI
  def initialize(basket)
    @basket = basket
  end

  def start
    loop do
      display_interface
      choice = gets.chomp

      case choice
      when '1' then add_product
      when '2' then clear_basket
      when '3' then break
      end
    end
  end

  private

  def display_interface
    system('clear') || system('cls')
    puts "ACME WIDGET CO\n\n"
    display_products
    display_basket
    display_menu
  end

  def display_products
    puts "Products:"
    @basket.catalog.all.each do |product|
      puts "  #{product.code} - #{product.name} - $#{'%.2f' % product.price}"
    end
    puts
  end

  def display_basket
    puts "Basket:"
    if @basket.items.empty?
      puts "  (empty)"
    else
      @basket.items.each { |item| puts "  #{item.code} - $#{'%.2f' % item.price}" }
      puts "  Total: $#{'%.2f' % @basket.total}"
    end
    puts
  end

  def display_menu
    puts "1) Add product  2) Clear basket  3) Quit"
    print "> "
  end

  def add_product
    print "Product code: "
    code = gets.chomp.upcase
    @basket.add(code) unless code.empty?
  rescue ArgumentError => e
    puts e.message
    sleep 1
  end

  def clear_basket
    @basket.clear
  end
end

