{{ config( materialised = 'incremental', unique_key = 'LISTING_ID') }}

select
    listing_id,
    host_id,
    property_type,
    room_type,
    city,
    country,
    accommodates,
    bedrooms,
    bathrooms,
    price_per_night,
    {{tags('price_per_night')}} as PRICE_PER_NIGHT_TAG,
    created_at
from {{ ref('bronze_listings') }}

