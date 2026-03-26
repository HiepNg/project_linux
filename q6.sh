echo "Đạo diễn tham gia sản xuất nhiều phim nhất: "
sql2csv --db sqlite:///tmdb.db --query "
select director, count(*) as total_film
from movies
group by director
order by total_film desc
limit 1"

# Do có nhiều diễn viên trong cột cast thế nên phải tách từng diễn viên ra rồi đếm
csvcut -c cast tmdb-movies.csv | \
awk '
NR==1 { next }
{   
    line = $0 
    # Ban đầu khi đếm có khá nhiều "", nên ta cần loại bỏ chúng
    gsub(/^"/, "", line)
    gsub(/"$/, "", line)
    n = split(line, arr, /\|/)
    for (i=1; i<=n; i++) {
        actor = arr[i]
        if (actor != "")
            count[actor]++}
}
END {
    max = 0
    top = ""

    for (a in count) {
        if (count[a] > max) {
            max = count[a]
            top = a
        }
    }

    print "Diễn viên đóng nhiều phim nhất:", top, "-", max, "phim"
}
'
