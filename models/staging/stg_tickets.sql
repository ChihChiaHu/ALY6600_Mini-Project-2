-- Staging: one row per support ticket, cleaned from raw tickets
-- closed_at is null for open tickets, which is expected
select
    cast(ticket_id as integer)             as ticket_id,
    cast(account_id as integer)            as account_id,
    cast(opened_at as timestamp)           as opened_at,
    cast(closed_at as timestamp)           as closed_at,
    lower(trim(priority))                  as priority,
    trim(category)                         as category,
    lower(trim(status))                    as status,
    cast(updated_at as timestamp)          as updated_at
from {{ source('clouddesk', 'tickets') }}
