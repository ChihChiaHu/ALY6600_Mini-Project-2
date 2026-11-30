-- Dimension: one row per account with subscription and user summary
with user_counts as (
    select account_id, count(*) as total_users
    from {{ ref('stg_users') }}
    group by account_id
)

select
    a.account_id,
    a.company_name,
    a.industry,
    a.region,
    a.signup_date,
    coalesce(s.total_subscriptions, 0)     as total_subscriptions,
    coalesce(s.active_subscriptions, 0)    as active_subscriptions,
    coalesce(s.churned_subscriptions, 0)   as churned_subscriptions,
    coalesce(s.active_mrr, 0)              as active_mrr,
    coalesce(s.active_seats, 0)            as active_seats,
    coalesce(u.total_users, 0)             as total_users
from {{ ref('stg_accounts') }} as a
left join {{ ref('int_account_subscriptions') }} as s
    on a.account_id = s.account_id
left join user_counts as u
    on a.account_id = u.account_id
