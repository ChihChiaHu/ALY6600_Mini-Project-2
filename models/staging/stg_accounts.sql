-- Staging: one row per account, cleaned from raw accounts
select
    cast(account_id as integer)            as account_id,
    trim(company_name)                     as company_name,
    coalesce(trim(industry), 'Unknown')    as industry,
    trim(region)                           as region,
    cast(signup_date as date)              as signup_date,
    cast(updated_at as timestamp)          as updated_at
from {{ source('clouddesk', 'accounts') }}
