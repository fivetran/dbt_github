{{ config(enabled=var('ctxt__using_github', true) and var('github__using_label', True)) }}

{{
    fivetran_utils.union_connections(
        connection_dictionary='github_sources',
        single_source_name='github',
        single_table_name='label'
    )
}}