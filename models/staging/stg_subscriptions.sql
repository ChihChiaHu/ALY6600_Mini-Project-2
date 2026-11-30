-- Staging: one row per subscription, cleaned from raw subscriptions
-- mrr = 99999 is a placeholder value, not real revenue, so it is set to null and flagged
select
    cast(subscription_id as integer)       as subscription_id,
    cast(account_id as integer)            as account_id,
    trim(plan)                             as plan,
    cast(seats as integer)                 as seats,
    case when mrr = 99999 then null
         else cast(mrr as decimal(10, 2)) end as mrr,
    (mrr = 99999)                          as is_mrr_placeholder,
    lower(trim(status))                    as status,
    cast(started_at as date)               as started_at,
    cast(updated_at as timestamp)          as updated_at
from {{ source('clouddesk', 'subscriptions') }}
