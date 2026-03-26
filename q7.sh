#!/bin/bash
# Ý tưởng giống ý 2 của q6
csvcut -c genres tmdb-movies.csv | \
awk '
NR==1 { next }
{
    line = $0
    gsub(/^"/, "", line)
    gsub(/"$/, "", line)
    n = split(line, arr, /\|/)
    for (i=1; i<=n; i++) {
        genres = arr[i]
        if (genres != "") count[genres]++
    }
}

END {
    for (a in count)
        print a "," count[a]
}
' | sort -t',' -k2,2nr 
