.LP
We can follow the use of words denoting the invasive \f[I]Arion vulgaris\f[P] in different languages.
See Figure 4 for the use of those words from 2004 to 2025.
.KF
.G1
.ps 10
frame  invis ht 7 wid 9 left solid bot solid
coord x 2002,2027 y 0.0,100
label bot "Year" down 1
label left "Search interest" left 1.2

# draw umeta solid color "lightblue"
#  draw meta solid color "black"
# draw dmeta solid color "mistyrose1"

# draw umeta dotted thickness 1
# draw meta solid 
# draw dmeta dashed

line dotted thickness 1 color "darkorange" from 2003,95 to 2004.5,95 ; " UK" ljust at 2004.5,95 
line solid thickness 0.6 color "black" from 2003,90 to 2004.5,90 ; " DK" ljust at 2004.5,90 
line dashed thickness 0.8 color "steelblue" from 2003,85 to 2004.5,85 ; " SE" ljust at 2004.5,85

draw umeta dotted thickness 1 color "darkorange"
draw meta dashed thickness 0.8 color "steelblue"
draw dmeta solid thickness 0.6 color "black"

copy "data/search-interest-uk-killer-slug.tsv" thru {
     if "$1" != "#" then {
        next umeta at $2,$4
     }
}
copy "data/search-interest-swedish-moerdarsnigel.tsv" thru {
     if "$1" != "#" then {
        next meta at $2,$4
     }
}

copy "data/search-interest-danish-draebersnegle.tsv" thru {
     if "$1" != "#" then {
        next dmeta at $2,$4
     }
}

"  2007 \[oq]15 Billion\[cq] Plague" ljust at 2007.5,95
"2024 (Worst on Record)" rjust at 2024,85
"2018 Severe drought  " rjust at 2018,70
arrow from 2017.7,70 to 2018.1,18
.G2
.QP
.vs 12
.ps 10
Figure 4.
Search interest for \[oq]killer slug\[cq] (in UK),
\[oq]dræber snegl\[cq] (in Denmark) and  \[oq]mördarsnigel\[cq] in Sweden.
The Google Trends data were retrieved 2026-10-27,
for the period 2004 to present,
which Google Trends returns as monthly values depicted here.
UK dotted, Denmark solid and Sweden dashed curve.
2007 and 2024 are two peak slug years common for the three years.
Two UK documents correlate with those peaks.
Slug plague.
.[
bbc slug 2007
.]
2024 Slugs wreak havoc.
.[
Guardian 2024
.]
On the other hand, in 2018 it was a severe drought in Sweden.
.[
SMHI 2021
.]
Google Trends normalizes its curves such that the maximum of a trend is set to 100.
.sp
.KE
.so annual-cycle-mean-and-error.ms
.PP
It is possible to summarize the data for each year with a simple index.
I call it the mean day of searches, $d bar$.
Let $I sub d$ be the search interest for a given day $d$, ($d = 1 ... 366$ allowing for leap years).
Then the mean day of searches is
.EQ
d bar = { sum from d=1 to 366  d I sub d} over { sum from d=1 to 366 I sub d }
.EN
.KF
.G1
.ps 10
frame  invis ht 7 wid 9 left solid bot solid
coord x 2003,2027 y 100,200
label bot "Year" down 1
label left "Mean day of searches" left 1.2

# draw umeta solid color "lightblue"
# draw meta solid color "black"
# draw dmeta solid color "mistyrose1"

draw umeta dotted thickness 1
draw meta dashed
draw dmeta solid


copy "data/mean-search-day-uk.tsv" thru {
     if "$1" != "#" then {
        next umeta at $1,$2
     }
}
copy "data/mean-search-day-se.tsv" thru {
     if "$1" != "#" then {
        next meta at $1,$2
     }
}
copy "data/mean-search-day-dk.tsv" thru {
     if "$1" != "#" then {
        next dmeta at $1,$2
     }
}
.G2
.QP
.vs 12
.ps 10
Figure 6.

.KE
.KF
.G1
.ps 10
frame  invis ht 7 wid 9 left solid bot solid
size=7
coord x 500, 700 y 140, 200

label left "Mean day of searches" left 1.2
label bot "Mean preciptation (mm)" down 1

# Intercept	65.0941320177774
# Slope	0.166083903863906

draw bul bullet color "black"

copy "data/correlation-search-rain.tsv" thru {
     if $1==2022 then {
       "\s[-4]\[bu]  $1\s[+4]" ljust at $2,$3
     } else {
       "\s[-4]$1  \[bu]\s[+4]" rjust at $2,$3
     }
}

draw solid
copy until "END" thru {next at $1, 65.09 + 0.1661*$1;}
510
700
END
"\s[-2]r=0.626\s[+2]" ljust at 515,200
"\s[-2]t=3.592\s[+2]" ljust at 515,197
"\s[-2]P=0.001823** (two tailed)\s[+2]" ljust at 515,194

.G2
.QP
.vs 12
.ps 10
Figure 7.

.KE
