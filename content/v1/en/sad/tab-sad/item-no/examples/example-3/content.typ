=== Example 3: Intentional Validation Error --- Invalid Zero or Negative Item Number
In this error scenario, an external XML upload or unvalidated payload supplies `0` (`"item-number": 0`) instead of starting the item sequence at `1`. ASYCUDA World rejects the item record because #strong[Item Number] must be a positive sequential integer starting from `1`.
