using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.CostofLiving
{
    /// <summary>
    /// Query options for the Cost of Living API
    /// </summary>
    public class CostofLivingQueryOptions
    {
        /// <summary>
        /// State name, state code (e.g., CA, NY), city name (e.g., Chicago, or Portland, ME) or 5-digit ZIP code (e.g., 78701).
        /// </summary>
        [JsonProperty("location")]
        public string Location { get; set; }

        /// <summary>
        /// A second location to compare against, in the same forms as location. Returns both cost indices, the percent difference and the equivalent salary
        /// </summary>
        [JsonProperty("compare")]
        public string Compare { get; set; }

        /// <summary>
        /// Annual salary in location to convert into its equivalent in the compare location (default 100000)
        /// </summary>
        [JsonProperty("salary")]
        public double? Salary { get; set; }
    }
}
