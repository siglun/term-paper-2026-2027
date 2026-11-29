.KF
.G1
.ps 10
size = 5.0
frame  invis ht 9 wid 11 left invis bot invis left solid
coord x 0,13 y -3,60
ticks bot off

barwid=0.2
capwid=0.15

"Jan" at (1,-3)
"Feb" at (2,-3)
"Mar" at (3,-3)
"Apr" at (4,-3)
"May" at (5,-3)
"Jun" at (6,-3)
"Jul" at (7,-3)
"Aug" at (8,-3)
"Sep" at (9,-3)
"Oct" at (10,-3)
"Nov" at (11,-3)
"Dec" at (12,-3)
 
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
