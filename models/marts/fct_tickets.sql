-- Fact: one row per support ticket
select
    ticket_id,
    account_id,
    opened_date,
    opened_at,
    closed_at,
    priority,
    category,
    status,
    is_open,
    resolution_hours
from {{ ref('int_tickets_enriched') }}
