#!/bin/bash
echo "Tổng doanh thu tất cả các phim: "
sql2csv --db sqlite:///tmdb.db --query "
select sum(revenue_adj)
from movies"

