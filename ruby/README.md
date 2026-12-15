# MCC Code Lookup API - Ruby Gem

MCC Code Lookup turns a merchant category code (MCC) into its description, or finds the codes for a kind of business by keyword such as restaurant, gas station or uber. Codes inside the airline, car rental and hotel ranges come back with their range group. Paid plans add a broad category, IRS reportability with the exemption when there is one, a travel and entertainment (T&E) flag and batches of up to 50 codes.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_mcclookup'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_mcclookup
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_mcclookup'

# Initialize the client
client = APIVerve::Mcclookup::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  code: "5812",
  search: "restaurant",
  category: "restaurants",
  limit: 10
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ code: "5812", search: "restaurant", category: "restaurants", limit: 10 })
  puts response["data"]
rescue APIVerve::Mcclookup::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Mcclookup::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Mcclookup::Client.new(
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/mcclookup?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/mcclookup?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/mcclookup?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
