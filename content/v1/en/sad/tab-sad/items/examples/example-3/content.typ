=== Example 3: Intentionally Invalid Zero Item Count
This example illustrates an invalid data payload where #strong[Total Number of Items] is set to `0` (`"number-of-items": 0`). Because every customs declaration must declare at least one commodity item (`>= 1`), this value fails mandatory validation and will be rejected.
