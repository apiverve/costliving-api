# Cost of Living API - Ruby Gem

Cost of Living is a cost of living API that returns price-level indices for US states and metropolitan areas, with the US average at 100, plus Census median rent. Paid plans add median home value, household income and rent-to-income, and compare two states or cities with salary equivalents for relocation decisions.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_costliving'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_costliving
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_costliving'

# Initialize the client
client = APIVerve::Costliving::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  location: "California",
  compare: "Denver",
  salary: 85000
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ location: "California", compare: "Denver", salary: 85000 })
  puts response["data"]
rescue APIVerve::Costliving::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Costliving::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Costliving::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "searchedLocation": "California",
    "region": "state-CA",
    "regionName": "California",
    "areaType": "state",
    "costIndex": 110.7,
    "description": "10.7% above average",
    "components": {
      "goods": 106.1,
      "housing": 154.3,
      "utilities": 158.9,
      "otherServices": 102.6
    },
    "housing": {
      "medianRent": 2036,
      "medianHomeValue": 734700,
      "medianHouseholdIncome": 99122,
      "rentToIncomePct": 24.6,
      "acsYear": 2024
    },
    "dataYear": 2024,
    "source": "BEA Regional Price Parities",
    "cpi": 357.468,
    "usAverageCPI": 337.511,
    "period": "2026-10",
    "cpiRegion": "west-large",
    "note": "Cost index is a BEA Regional Price Parity: price level relative to the US average (100). Values above 100 indicate higher than average cost of living. cpi and usAverageCPI are Census-region CPI levels, valid for price change over time, not for comparing areas."
  }
}
```

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/costliving?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/costliving?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/costliving?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
