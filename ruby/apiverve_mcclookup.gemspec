# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_mcclookup"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "MCC Code Lookup API - Ruby Client"
  spec.description   = "MCC Code Lookup turns a merchant category code (MCC) into its description, or finds the codes for a kind of business by keyword such as restaurant, gas station or uber. Codes inside the airline, car rental and hotel ranges come back with their range group. Paid plans add a broad category, IRS reportability with the exemption when there is one, a travel and entertainment (T&E) flag and batches of up to 50 codes."
  spec.homepage      = "https://apiverve.com/marketplace/mcclookup?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/mcclookup-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/mcclookup"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
