{{ config(enabled=var('ctxt__using_github', true) and var('ctxt__github_run_all_models', true) and (var('github__using_issue_label', True) and var('github__using_label', True))) }}

with issue_label as (
    select *
    from {{ ref('int_github__issue_label_joined') }}
)

select
  source_relation,
  issue_id,
  {{ fivetran_utils.string_agg( 'label', "', '" )}} as labels
from issue_label
group by issue_id, source_relation
