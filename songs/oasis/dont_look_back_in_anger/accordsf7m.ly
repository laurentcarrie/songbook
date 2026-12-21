\include "macros.ly"
\version "2.24.2"

\markup \override #'(fret-diagram-details . ((finger-code . none) (number-type . arabic))) \override #'(size . 1.1) \line {
  \center-column { \override #'(font-name . "songbook") \fontsize #2 \concat { "C" } \fret-diagram-terse "x;3;2;o;1;o;" }
  \hspace #2
  \center-column { \override #'(font-name . "songbook") \fontsize #2 \concat { "F" \raise #0.8 \fontsize #-3 "Δ" "/C" } \fret-diagram-terse "x;3;3;2;1;o;" }
}
