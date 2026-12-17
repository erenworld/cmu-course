-- Most common release languages. Find the 10 languages that the most releases are sung or spoken in. Report the language name and the number of releases in that language, sorted by that count descending, breaking ties by language name ascending.

-- Output schema
-- language_name|num_releases

-- Sample output (the first row of the expected result)
-- English|26664

SELECT l.name AS language_name, COUNT(*) AS num_releases
FROM release AS r
    JOIN language AS l ON l.id = r.language
GROUP BY l.name
ORDER BY num_releases DESC, language_name ASC
LIMIT 10;