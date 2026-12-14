{{ config(enabled=var('github__run_non_context_models', true)) }}

with issue_joined as (
    select *
    from {{ ref('int_github__issue_joined') }}  
)

select
  *
from issue_joined
where is_pull_request
