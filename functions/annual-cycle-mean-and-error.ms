.LP
There is clear seasonality in the search interest.
This can be seen in Figure 5.
.KF
.G1
.ps 10
size = 5.0
frame  invis ht 9 wid 11  bot invis left solid
scale_bott = -3.5
coord x 0,13 y scale_bott,60

label bot "Month" down 0.5
label left "Search interest" left 1.2

ticks bot off

barwid=0.2
capwid=0.15



"Jan" at (1,scale_bott)
"Feb" at (2,scale_bott)
"Mar" at (3,scale_bott)
"Apr" at (4,scale_bott)
"May" at (5,scale_bott)
"Jun" at (6,scale_bott)
"Jul" at (7,scale_bott)
"Aug" at (8,scale_bott)
"Sep" at (9,scale_bott)
"Oct" at (10,scale_bott)
"Nov" at (11,scale_bott)
"Dec" at (12,scale_bott)
 
# copy until "DONE" thru {
#           bar 1.5,$1, 1.75, $1+0.2 fill $2
#          $3 size -2 ljust at 1.8,$1+0.1
#     }
#     9 0.25 "Copying"
#     8.5 0.5 "Initialization"
#     8  0.9 "Checksum"
#     DONE

# annual-cycle-dk.text  annual-cycle-se.text  

bar 1,50, 2, 52  fillcolor "lightblue"; "UK" ljust at (2.5,50.5)

bar 1,54, 2, 56  fillcolor "mistyrose"; "DK"     ljust at (2.5,54.5)

bar 1,58, 2, 60  fillcolor "grey60"; "SE"  ljust at (2.5,58.5)

# Data layout assumed: "X-Value Height ErrorAmount"

copy "data/annual-cycle-uk.text" thru {
   # Draw the main bar

   x = $1 - barwid
   bar up x ht $2 wid barwid fillcolor "lightblue"

   line from x,$2+$3 to x,$2-$3
   
   # Draw horizontal caps on error bar
   line from x-capwid*barwid,$2+$3 to x+capwid*barwid,$2+$3
   line from x-capwid*barwid,$2-$3 to x+capwid*barwid,$2-$3
}


copy "data/annual-cycle-dk.text" thru {
   # Draw the main bar

   bar up $1 ht $2 wid barwid fillcolor "mistyrose1"

   line from $1,$2+$3 to $1,$2-$3
   
   # Draw horizontal caps on error bar
   line from $1-capwid*barwid,$2+$3 to $1+capwid*barwid,$2+$3
   line from $1-capwid*barwid,$2-$3 to $1+capwid*barwid,$2-$3
}

copy "data/annual-cycle-se.text" thru {
   # Draw the main bar

   x = $1 + barwid

   bar up x ht $2 wid barwid fillcolor "grey60"

   line from x,$2+$3 to x,$2-$3
   
   # Draw horizontal caps on error bar
   line from x-capwid*barwid,$2+$3 to x+capwid*barwid,$2+$3
   line from x-capwid*barwid,$2-$3 to x+capwid*barwid,$2-$3

}
.G2
.QP
.vs 12
.ps 10
Figure 5.
The annyual cycle in search interest for \[oq]killer slug\[cq] (in UK),
\[oq]dræber snegl\[cq] (in Denmark) and  \[oq]mördarsnigel\[cq] in Sweden.
The error bars show $+- ^ 1 ^ sigma$.
The graph is based on the data presented in Figure 4.
I read the graph as reflecting the yearly cycle of killer slugs and gardeners.
UK slugs wake up earlier in the year,
.KE
