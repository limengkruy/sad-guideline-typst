### Example 3: Intentionally Invalid Page Sequence

This example illustrates an invalid data state (such as a corrupted third-party XML upload) where **Current Form Page (Sub-box 1)** is set to `3` while **Total Form Pages (Sub-box 2)** is set to `1`. Because the current subset page number cannot exceed the total number of pages in the declaration, this entry violates cross-field validation rules and will be rejected.
