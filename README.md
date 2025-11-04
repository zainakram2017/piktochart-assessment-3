# Piktochart Assessment 3 - Acme Widget Co - Sales System

A CLI based ruby shopping basket with dynamic pricing and offers.

## Demo

<img src="demo.gif" width="600" alt="Demo">

## Products

| Code | Name         | Price  |
|------|--------------|--------|
| R01  | Red Widget   | $32.95 |
| G01  | Green Widget | $24.95 |
| B01  | Blue Widget  | $7.95  |

## Rules

**Delivery:**

- Under $50: $4.95
- $50-$89.99: $2.95  
- $90+: Free

**Offers:**

- Red Widget: Buy one, get second half price

## Usage

```bash
ruby bin/basket
```

## API

```ruby
catalog = ProductCatalog.default
delivery_rule = DeliveryRule.default
offers = [Offers::BuyOneGetOneHalfPrice.new(product_code: 'R01')]

basket = Basket.new(catalog: catalog, delivery_rule: delivery_rule, offers: offers)
basket.add('B01').add('G01')
basket.total  # => BigDecimal("37.85")
```

## Tests

| Products                  | Total  |
|---------------------------|--------|
| B01, G01                  | $37.85 |
| R01, R01                  | $54.37 |
| R01, G01                  | $60.85 |
| B01, B01, R01, R01, R01   | $98.27 |

Run: `bundle exec rspec`

## Architecture

**Components**:

- `Product` - Value object
- `ProductCatalog` - Repository pattern
- `Basket` - Pricing coordinator
- `DeliveryRule` - Cost calculator
- `Offers::*` - Strategy pattern

**Principles:**

- Dependency injection
- Separation of concerns
- Small interfaces
- Extensible via strategies
