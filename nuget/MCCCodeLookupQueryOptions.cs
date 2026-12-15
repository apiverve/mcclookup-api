using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.MCCCodeLookup
{
    /// <summary>
    /// Query options for the MCC Code Lookup API
    /// </summary>
    public class MCCCodeLookupQueryOptions
    {
        /// <summary>
        /// One MCC, or several separated by commas (up to 5 on Free, 50 on paid plans). A range such as 3000-3299 returns the range group
        /// </summary>
        [JsonProperty("code")]
        public string Code { get; set; }

        /// <summary>
        /// Keywords to search code descriptions and categories. Everyday words work too, such as coffee, gas station, uber or atm
        /// </summary>
        [JsonProperty("search")]
        public string Search { get; set; }

        /// <summary>
        /// Only return codes in this broad category, alone to browse it or with search to narrow it: agricultural, contractors, airlines, car_rental, lodging, travel, transportation, utilities_telecom, wholesale, retail, grocery, automotive, clothing, restaurants, direct_marketing, financial, gambling, personal_services, business_services, repair, entertainment, healthcare, professional, education, organizations or government
        /// </summary>
        [JsonProperty("category")]
        public string Category { get; set; }

        /// <summary>
        /// Maximum search or category results (1-25); free plans get up to 5
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }
    }
}
