{{ config(enabled=var('github__run_non_context_models', true)) }}

with issue_comment as (
    select *
    from {{ ref('stg_github__issue_comment') }}
)

select
  source_relation,
  issue_id,
  count(*) as number_of_comments
from issue_comment
group by issue_id, source_relation