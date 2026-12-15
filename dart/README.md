# Cost of Living API - Dart/Flutter Client

Cost of Living is a cost of living API that returns price-level indices for US states and metropolitan areas, with the US average at 100, plus Census median rent. Paid plans add median home value, household income and rent-to-income, and compare two states or cities with salary equivalents for relocation decisions.

[![pub package](https://img.shields.io/pub/v/apiverve_costliving.svg)](https://pub.dev/packages/apiverve_costliving)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Cost of Living API](https://apiverve.com/marketplace/costliving?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_costliving: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_costliving/apiverve_costliving.dart';

void main() async {
  final client = CostlivingClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'location': 'California',
      'compare': 'Denver',
      'salary': 85000
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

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

## API Reference

- **API Home:** [Cost of Living API](https://apiverve.com/marketplace/costliving?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/costliving](https://docs.apiverve.com/ref/costliving?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
