{% snapshot snap_subscriptions %}

{{
    config(
        target_schema='snapshots',
        unique_key='subscription_id',
        strategy='timestamp',
        updated_at='updated_at'
    )
}}

select * from {{ source('clouddesk', 'subscriptions') }}

{% endsnapshot %}
