#!/bin/bash

echo "Bộ phim có doanh thu lớn nhất là: "
sql2csv --db sqlite:///tmdb.db --query "
select id, imdb_id, original_title, homepage, director, release_year, revenue_adj
from movies
where revenue_adj = (select max(revenue_adj) from movies)"

echo "Bộ phim có doanh thu thấp nhất là: "
sql2csv --db sqlite:///tmdb.db --query "
select id, imdb_id, original_title, homepage, director, release_year, revenue_adj
from movies
where revenue_adj = (select min(revenue_adj) from movies
where revenue_adj >0)"



