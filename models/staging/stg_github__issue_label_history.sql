--To disable this model, set the github__using_issue_label_history variable within your dbt_project.yml file to False.
{{ config(enabled=var('ctxt__using_github', true) and var('ctxt__github_run_all_models', true) and var('github__using_issue_label_history', True)) }}

with issue_label_history as (

    select *
    from {{ ref('stg_github__issue_label_history_tmp') }}

), macro as (
    select
        /*
        The below macro is used to generate the correct SQL for package staging models. It takes a list of columns
        that are expected/needed (staging_columns from dbt_github/models/tmp/) and compares it with columns
        in the source (source_columns from dbt_github/macros/).

        For more information refer to our dbt_fivetran_utils documentation (https://github.com/fivetran/dbt_fivetran_utils.git).
        */
            {{
            fivetran_utils.fill_staging_columns(
                source_columns=adapter.get_columns_in_relation(ref('stg_github__issue_label_history_tmp')),
                staging_columns=get_issue_label_history_columns()
            )
        }}
        {{ fivetran_utils.apply_source_relation(package_name='github') }}

    from issue_label_history

), fields as (

    select
        source_relation,
        issue_id,
        label_id,
        cast(updated_at as {{ dbt.type_timestamp() }}) as updated_at,
        labeled as is_labeled,
        actor_id,
        cast(_fivetran_synced as {{ dbt.type_timestamp() }}) as _fivetran_synced
    from macro
)

select *
from fields
