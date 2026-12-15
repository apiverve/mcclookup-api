/**
 * Basic Example - MCC Code Lookup API
 *
 * This example demonstrates how to use the MCC Code Lookup API.
 * Make sure to set your API key in the .env file or replace '[YOUR_API_KEY]' below.
 */

require('dotenv').config();
const mcclookupAPI = require('../index.js');

// Initialize the API client
const api = new mcclookupAPI({
    api_key: process.env.API_KEY || '[YOUR_API_KEY]'
});

// Example query
var query = {
  code: "5812",
  search: "restaurant",
  category: "restaurants",
  limit: 10
};

// Make the API request using callback
console.log('Making request to MCC Code Lookup API...\n');

api.execute(query, function (error, data) {
    if (error) {
        console.error('Error occurred:');
        if (error.error) {
            console.error('Message:', error.error);
            console.error('Status:', error.status);
        } else {
            console.error(JSON.stringify(error, null, 2));
        }
        return;
    }

    console.log('Response:');
    console.log(JSON.stringify(data, null, 2));
});
