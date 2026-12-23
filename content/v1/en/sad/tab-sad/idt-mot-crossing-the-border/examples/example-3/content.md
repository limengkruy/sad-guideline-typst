### Example 3: Intentional Validation Error - Missing Identity, Zero Truck Count, and 3-Letter Country Code

In this invalid scenario, the declarant leaves **Identity of Border Transport (Sub-box 1)** empty (`""`), enters `0` in **Number of Transport Units / Trucks**, and enters a three-letter code (`"VNM"`) instead of `"VN"` in **Nationality of Border Transport (Sub-box 2)**. ASYCUDA World rejects the declaration because the active border transport identity is missing, the unit count cannot be zero, and `"VNM"` violates the 2-letter ISO 3166-1 alpha-2 country code format.
