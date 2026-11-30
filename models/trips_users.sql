select trips_prep.*,
users.sex,
extract(year from trips_prep.started_at) - extract(year from users.birth_date)
from {{ref('trips_prep')}} as trips_prep
left join {{source('scooters_raw','users')}} as users
on trips_prep.user_id = users.id

