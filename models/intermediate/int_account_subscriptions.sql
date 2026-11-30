-- Intermediate: reshape subscriptions to one row per account
select
    account_id,
    count(*)                                              as total_subscriptions,
    count(*) filter (where status = 'active')             as active_subscriptions,
    count(*) filter (where status = 'churned')            as churned_subscriptions,
    sum(mrr) filter (where status = 'active')             as active_mrr,
    sum(seats) filter (where status = 'active')           as active_seats
from {{ ref('stg_subscriptions') }}
group by account_id
