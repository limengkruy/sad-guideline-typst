### Example 3: Intentional Validation Error - Invalid 3-Letter Code and Unrecognized Regional Code

In this invalid scenario, the declarant enters a three-letter code (`"SGP"`) instead of the required two-letter ISO 3166-1 alpha-2 code (`"SG"`) in **Country of Last Consignment / First Destination Code**, and enters an unrecognized value (`"INVALID-REG"`) in **Regional / State Code**. ASYCUDA World rejects the entry because `"SGP"` fails the 2-character ISO country code validation and `"INVALID-REG"` does not exist in the regional reference table.
