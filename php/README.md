# MCC Code Lookup API - PHP Package

MCC Code Lookup turns a merchant category code (MCC) into its description, or finds the codes for a kind of business by keyword such as restaurant, gas station or uber. Codes inside the airline, car rental and hotel ranges come back with their range group. Paid plans add a broad category, IRS reportability with the exemption when there is one, a travel and entertainment (T&E) flag and batches of up to 50 codes.

## Installation

Install via Composer:

```bash
composer require apiverve/mcclookup
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Mcclookup\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'code' => '5812',
    'search' => 'restaurant',
    'category' => 'restaurants',
    'limit' => 10
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Mcclookup\Client;
use APIVerve\Mcclookup\Exceptions\APIException;
use APIVerve\Mcclookup\Exceptions\ValidationException;

try {
    $response = $client->execute(['code' => '5812', 'search' => 'restaurant', 'category' => 'restaurants', 'limit' => 10]);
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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/mcclookup?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/mcclookup?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/mcclookup?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
