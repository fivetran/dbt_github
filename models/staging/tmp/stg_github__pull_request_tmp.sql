{{ config(enabled=var('ctxt__using_github', true)) }}

{{
    fivetran_utils.union_connections(
        connection_dictionary='github_sources',
        single_source_name='github',
        single_table_name='pull_request'
    )
}}
