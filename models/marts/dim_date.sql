-- Dimension: one row per calendar day covering all ticket dates
with bounds as (
    select
        min(cast(opened_at as date)) as start_date,
        max(cast(coalesce(closed_at, opened_at) as date)) as end_date
    from {{ ref('stg_tickets') }}
),

days as (
    select cast(unnest(generate_series(start_date, end_date, interval 1 day)) as date) as date_day
    from bounds
)

select
    date_day,
    year(date_day)                         as year,
    quarter(date_day)                      as quarter,
    month(date_day)                        as month,
    monthname(date_day)                    as month_name,
    dayofweek(date_day)                    as day_of_week,
    dayname(date_day)                      as day_name,
    dayofweek(date_day) in (0, 6)          as is_weekend
from days
