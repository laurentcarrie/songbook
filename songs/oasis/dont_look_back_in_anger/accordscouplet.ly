\include "macros.ly"
\version "2.24.2"

\markup \override #'(fret-diagram-details . ((finger-code . none) (number-type . arabic))) \override #'(size . 1.1) \line {
  \center-column { \override #'(font-name . "songbook") \fontsize #2 \concat { "G" \raise #0.8 \fontsize #-3 "6" "/B" } \fret-diagram-terse "x;2;o;o;1;o;" }
  \hspace #2
  \center-column { \override #'(font-name . "songbook") \fontsize #2 \concat { "F" \raise #0.8 \fontsize #-3 "Δ sus2" "/C" } \fret-diagram-terse "x;3;3;o;1;o;" }
}
