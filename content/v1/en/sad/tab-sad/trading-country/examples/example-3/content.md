### Example 3: Intentionally Invalid 3-Letter Country Code

This example illustrates a validation error where **Trading Country Code** is populated with `"SGP"` (a 3-letter code instead of the required 2-letter ISO code `"SG"`) and **Regional / State Code** contains an unverified string `"INVALID"`. ASYCUDA World rejects `"SGP"` because **Trading Country Code** accepts only valid 2-letter ISO 3166-1 alpha-2 codes.
