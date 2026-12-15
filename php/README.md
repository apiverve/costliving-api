# Cost of Living API - PHP Package

Cost of Living is a cost of living API that returns price-level indices for US states and metropolitan areas, with the US average at 100, plus Census median rent. Paid plans add median home value, household income and rent-to-income, and compare two states or cities with salary equivalents for relocation decisions.

## Installation

Install via Composer:

```bash
composer require apiverve/costliving
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Costliving\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'location' => 'California',
    'compare' => 'Denver',
    'salary' => 85000
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Costliving\Client;
use APIVerve\Costliving\Exceptions\APIException;
use APIVerve\Costliving\Exceptions\ValidationException;

try {
    $response = $client->execute(['location' => 'California', 'compare' => 'Denver', 'salary' => 85000]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/costliving?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/costliving?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/costliving?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
