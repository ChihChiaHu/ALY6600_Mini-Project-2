-- Staging: one row per user, cleaned from raw users
select
    cast(user_id as integer)               as user_id,
    cast(account_id as integer)            as account_id,
    lower(trim(email))                     as email,
    lower(trim(role))                      as role,
    cast(created_at as date)               as created_at,
    cast(last_login as date)               as last_login,
    cast(updated_at as timestamp)          as updated_at
from {{ source('clouddesk', 'users') }}
