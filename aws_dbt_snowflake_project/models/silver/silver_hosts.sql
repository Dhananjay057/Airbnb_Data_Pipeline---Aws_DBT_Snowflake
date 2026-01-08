{{ config( materialised = 'incremental', unique_key = 'HOST_ID') }}

select
    host_id,
    replace(host_name, ' ', '_') as host_name,
    host_since,
    is_superhost,
    response_rate,
    CASE
        WHEN response_rate >= 90 THEN 'excellent'
        WHEN response_rate >= 80 AND response_rate < 90 THEN 'good'
        WHEN response_rate >= 60 AND response_rate < 80 THEN 'average'
        ELSE 'poor'
    END as response_rate_quality,
    created_at
from {{ ref('bronze_hosts') }} 