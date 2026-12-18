.KF
.so search-interest-2004-2026.ms
.KE
.KF
.so annual-cycle-mean-and-error.ms
.KE
.section
.LP
We saw above that the Spanish slug, \f[I]Arion vulgaris\f[P], had established itself in Sweden by 1975 and how it became known as mördarsnigel (killer slug) in the country during the early 1990s.
We can follow the gardening public's desperation when facing the invasion using Google Trends.
See Figure 4 for the use of those words for UK, Denmark and Sweden from 2004 to 2025.
The data collected and the scripts used for calculations are on GitHub.
.[
Lundberg scripts data sources methods
.]
.PP
Figure 4 exhibits annual cycles, with peaks each summer when the gardening public is trying Google to find remedies against the pest.
The cycle is shown in more detail in Figure 5.
The trend that the gardening public is searching more intensively during May\[en]June in the UK,
whereas here in Denmark and Sweden we wait until June\[en]July is significant.
.PP
It is possible to summarize the data for each year with a simple index.
I call it the mean day of searches, $d bar$.
Let $I sub d$ be the search interest for a given day $d$, ($d = 1 ... 366$ allowing for leap years).
Then the mean day\** of searches is
.EQ C (5)
d bar = { sum from d=1 to 366  d I sub d} over { sum from d=1 to 366 I sub d }
.EN
.FS
The day numbers refer to the first of each month,
so the true centre of the season is about two weeks later than the computed value.
This offset is the same for all years and countries and does not affect comparisons.
.FE
Think of the bars of Figure 5 as related to the distributions of the days the gardening public searches for killer slugs in three languages in three countries.
Then you can think of $d bar$ as the centre of gravity for such a distribution.
Figure 6 shows how that quantity changes over time.
Denmark and Sweden are following each other,
because of the climates.
UK searches peak earlier in Figure 5, and consequently $d bar$ for each year lies below the Scandinavian ones.
The $d bar$ is high for years that the slug season is late.
.KF
.G1
.ps 10
frame  invis ht 7 wid 9 left solid bot solid
coord x 2003,2027 y 100,200
label bot "Year" down 1
label left "Mean day of searches ($d bar$)" left 1.2

# draw umeta solid color "lightblue"
# draw meta solid color "black"
# draw dmeta solid color "mistyrose1"

line dotted thickness 1 color "black" from 2015,125 to 2019,125 ; " UK" ljust at 2020,125 
line solid color "black" from 2015,120 to 2019,120 ; " DK" ljust at 2020,120 
line dashed color "black" from 2015,115 to 2019,115 ; " SE" ljust at 2020,115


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
Figure 6. Mean day of searches (see Equation 5).
The two Scandinavian countries exhibit similar graphs for
\[oq]dræbersnegle\[cq] and \[oq]mördarsnigel\[cq] (Danish and Swedish),
whereas the gardening people in the UK search for \[oq]killer slug\[cq] almost a month earlier.
.sp
.KE
.KF
.G1
.ps 10
frame  invis ht 7 wid 9 left solid bot solid
size=7
coord x 500, 700 y 140, 200

label left "Mean day of searches ($d bar$)" left 1.2
label bot "Mean annual precipitation (mm)" down 1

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
Mean day of searches (see Equation 5),
graphed against mean annual precipitation.
The precipitation data was downloaded from World Bank Group's Climate Change Knowledge Portal.
.[
climatology  Precipitation
.]
.sp
.KE
.PP
Precipitation is directly influencing the survival and reproduction of slugs.
It favours plants as well.
In Figure 7 I plot $d bar$ against mean annual precipitation.
There is a strong correlation between the two.
I tried correlating $d bar$ against mean annual temperature but there was no significance.
The use of words and language is a direct proper function,
.[
Millikan Language Thought 1984
.]
used by the gardening public.
From personal experience I assure you that the gardening public has more time to search Google when it is raining than when it is nice and warm.
