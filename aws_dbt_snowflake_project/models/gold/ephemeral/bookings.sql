{{ config(materialized = 'ephemeral') }}

with BOOKINGS as (
    select
        BOOKING_ID,
        BOOKING_DATE,
        BOOKING_STATUS,
        CREATED_AT
    from {{ ref('obt') }}
)

select * from BOOKINGS