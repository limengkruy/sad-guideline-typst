### Example 3: Intentional Validation Error - Invalid Non-Boolean Value

In this error scenario, an external XML/JSON integration payload passes the string `"YES"` (`"containerized-check": "YES"`) instead of a boolean value (`true` or `false`), or a declarant checks `true` on a break-bulk shipment without providing any container records in `Box 31` and the **Containers** tab. The system rejects the invalid data representation or blocks registration due to missing mandatory container records.
