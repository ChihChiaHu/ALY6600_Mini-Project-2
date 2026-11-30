-- Intermediate: add account attributes and resolution time to each ticket
select
    t.ticket_id,
    t.account_id,
    a.industry,
    a.region,
    t.opened_at,
    t.closed_at,
    cast(t.opened_at as date)              as opened_date,
    t.priority,
    t.category,
    t.status,
    t.status = 'open'                      as is_open,
    date_diff('hour', t.opened_at, t.closed_at) as resolution_hours
from {{ ref('stg_tickets') }} as t
left join {{ ref('stg_accounts') }} as a
    on t.account_id = a.account_id
