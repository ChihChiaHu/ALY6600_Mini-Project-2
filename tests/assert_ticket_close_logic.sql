-- Custom business rule test
-- Rule: an open ticket must not have a closed_at, a closed or resolved ticket must
-- have a closed_at, and closed_at can never be earlier than opened_at.
-- Why it matters: resolution_hours in fct_tickets is closed_at - opened_at. If a
-- closed ticket had no closed_at, it would drop out of average resolution time. If
-- closed_at were before opened_at, it would create negative hours and make the
-- support team look faster than it really is.
-- The test fails if any row is returned.

select
    ticket_id,
    status,
    opened_at,
    closed_at
from {{ ref('fct_tickets') }}
where (status = 'open' and closed_at is not null)
   or (status in ('closed', 'resolved') and closed_at is null)
   or (closed_at < opened_at)
