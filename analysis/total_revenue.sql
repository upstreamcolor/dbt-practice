WITH payments AS (
    SELECT 
        *
    FROM {{ ref('stg_stripe__payment') }}
),

aggregated as ( 
    SELECT 
        SUM(amount) as total_revenue 
    FROM payments 
    WHERE status = 'success' 
) 

SELECT * FROM aggregated