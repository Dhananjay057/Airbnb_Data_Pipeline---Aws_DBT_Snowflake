{{ config(materialized='incremental', unique_key = 'BOOKING_ID') }}

select 
    BOOKING_ID,
    LISTING_ID,
    BOOKING_DATE,
    {{ multiply('NIGHTS_BOOKED', 'BOOKING_AMOUNT', 2) }} as TOTAL_PRICE,
    CLEANING_FEE,
    SERVICE_FEE,
    BOOKING_STATUS,
    CREATED_AT
from {{ ref('bronze_bookings') }}

{% if is_incremental() %}
    WHERE CREATED_AT > (select COALESCE(max(CREATED_AT),'1900-01-01') from {{ this }})
{% endif %}