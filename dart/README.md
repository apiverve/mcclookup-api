# MCC Code Lookup API - Dart/Flutter Client

MCC Code Lookup turns a merchant category code (MCC) into its description, or finds the codes for a kind of business by keyword such as restaurant, gas station or uber. Codes inside the airline, car rental and hotel ranges come back with their range group. Paid plans add a broad category, IRS reportability with the exemption when there is one, a travel and entertainment (T&E) flag and batches of up to 50 codes.

[![pub package](https://img.shields.io/pub/v/apiverve_mcclookup.svg)](https://pub.dev/packages/apiverve_mcclookup)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [MCC Code Lookup API](https://apiverve.com/marketplace/mcclookup?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_mcclookup: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_mcclookup/apiverve_mcclookup.dart';

void main() async {
  final client = McclookupClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'code': '5812',
      'search': 'restaurant',
      'category': 'restaurants',
      'limit': 10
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
    "count": 1,
    "results": [
      {
        "code": "5812",
        "description": "Eating Places, Restaurants",
        "rangeGroup": null,
        "networkSpecific": null,
        "irsListed": true,
        "category": "restaurants",
        "categoryName": "Restaurants and Bars",
        "irsReportable": false,
        "reportingException": {
          "regulation": "Treas. Reg. §1.6041-3(c)",
          "reason": "Payments for merchandise, telegrams, telephone, freight, storage and similar charges are not reportable."
        },
        "travelAndEntertainment": true,
        "travelAndEntertainmentType": "meals"
      }
    ],
    "notFound": []
  }
}
```

## API Reference

- **API Home:** [MCC Code Lookup API](https://apiverve.com/marketplace/mcclookup?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/mcclookup](https://docs.apiverve.com/ref/mcclookup?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
