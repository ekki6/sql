WITH ranked AS (
    SELECT
        category,
        store,
        unit_sales,
        row_number() OVER (
            PARTITION BY category
            ORDER BY unit_sales DESC
        ) AS foo
    FROM store_sales
)
SELECT *
FROM ranked
WHERE foo = 1
ORDER BY category;
