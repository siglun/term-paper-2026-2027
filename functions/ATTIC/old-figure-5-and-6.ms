.KF
.G1
.ps 10
frame  invis ht 7 wid 9 left solid bot solid
coord x 0,366 y 0.0,100
label bot "Day" down 1
label left "Search interest" left 1.2

draw umeta bullet color "lightblue"
draw meta bullet color "black"
draw dmeta bullet color "mistyrose1"

copy "data/search-interest-uk-killer-slug.tsv" thru {
     if "$1" != "#" then {
        next umeta at $3-6,$4
     }
}

copy "data/search-interest-swedish-moerdarsnigel.tsv" thru {
     if "$1" != "#" then {
        next meta at $3+6,$4
     }
}

copy "data/search-interest-danish-draebersnegle.tsv" thru {
     if "$1" != "#" then {
        next dmeta at $3,$4
     }
}
.G2

.QP
.vs 12
.ps 10
Figure 5.


.KE

.KF
.G1
.ps 10
frame  invis ht 7 wid 9 left solid bot solid
coord x 0,366 y 0.0,1
label bot "Day" down 1
label left "Normalized search interest" left 1.2

draw umeta bullet color "lightblue"
draw meta bullet color "black"
draw dmeta bullet color "mistyrose1"

copy "data/search-interest-uk-killer-slug-normalized.tsv" thru {
     if "$1" != "#" then {
        next umeta at $3-6,$5
     }
}

copy "data/search-interest-swedish-moerdarsnigel-normalized.tsv" thru {
     if "$1" != "#" then {
        next meta at $3+6,$5
     }
}

copy "data/search-interest-danish-draebersnegle-normalized.tsv" thru {
     if "$1" != "#" then {
        next dmeta at $3,$5
     }
}
.G2
.QP
.vs 12
.ps 10
Figure 6.
.KE
