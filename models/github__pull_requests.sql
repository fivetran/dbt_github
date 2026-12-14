{{ config(enabled=var('ctxt__using_github', true) and var('ctxt__github_run_all_models', true)) }}

with issue_joined as (
    select *
    from {{ ref('int_github__issue_joined') }}  
)

select
  *
from issue_joined
where is_pull_request
