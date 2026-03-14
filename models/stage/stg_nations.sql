
{{ config( query_tag = 'nations', tags = 'One') }}

select
    {{ dbt_utils.generate_surrogate_key(['n_nationkey']) }} as nation_surrogate_key,
    n_nationkey as nation_id,
    n_regionkey as region_id,
    n_name as name,
    n_comment as comment
from {{ source('src', 'nations') }}