SELECT  l.name,
        l.begin_date_year
FROM label AS l
WHERE l.begin_date_year >= 1800
ORDER BY l.begin_date_year ASC, l.name
LIMIT 10;