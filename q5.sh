#!/bin/bash
echo "Top 10 phim có doanh thu cao nhất: "
sql2csv --db sqlite:///tmdb.db --query "
select id, imdb_id, original_title, release_year, revenue_adj
from movies
order by revenue_adj desc
limit 10"
