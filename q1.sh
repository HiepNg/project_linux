#!/bin/bash
# Bước 1: Khi đọc dữ liệu, ta nhận thấy cần phải convert release date về format chuẩn có dạng yyyy/mm/dd để có thể sort

csvcut -c id,release_date tmdb-movies.csv | \
awk -F',' '
BEGIN { OFS="," }

NR==1 {
    print "id,convert_date"
    next
}
$2 ~ /^[0-9]+\/[0-9]+\/[0-9]+$/ {
    split($2, d, "/")

    mm = d[1] + 0
    dd = d[2] + 0
    yy = d[3] + 0

    if (yy <= 25)
        yyyy = 2000 + yy
    else
        yyyy = 1900 + yy

    convert_date = sprintf("%04d-%02d-%02d", yyyy, mm, dd)

    print $1, convert_date
}
' > convert1_date.csv

# Bước 2: Sau khi đã convert release_date thì ta tiến hành ghép chúng với data ban đầu và sort rồi lưu
csvsql --db sqlite:///tmdb.db --tables movies --insert tmdb-movies.csv
csvsql --db sqlite:///tmdb.db --tables dates --insert convert_date.csv

sql2csv --db sqlite:///tmdb.db --query "
SELECT movies.*, dates.convert_date
FROM movies
LEFT JOIN dates ON movies.id = dates.id
ORDER BY dates.convert_date DESC
" > movies_sorted.csv
