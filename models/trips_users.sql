select trips_prep.*,
users.sex,
extract(year from trips_prep.started_at) - extract(year from users.birth_date) as age,
{{ updated_at() }}
from {{ref('trips_prep')}} as trips_prep
left join {{source('scooters_raw','users')}} as users
on trips_prep.user_id = users.id
{% if is_incremental() %}
    where
        trips_prep.id > (select max(id) from {{ this }})
    order by
        trips_prep.id
    limit
        75000
{% else %}
    where
        trips_prep.id <= 75000
{% endif %}
