#!/bin/bash

sql2csv --db sqlite:///tmdb.db --query "
select id, imdb_id, original_title, homepage, director, vote_average, release_year
from movies
where (vote_average  > 7.5)
order by vote_average  DESC" > movies_high_rating.csv

echo "movies_high_rating.csv"
