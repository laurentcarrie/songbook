\include "macros.ly"
\version "2.24.2"

\markup \override #'(fret-diagram-details . ((finger-code . none) (number-type . arabic))) \override #'(size . 1.1) \line {
  \center-column { \override #'(font-name . "songbook") \fontsize #2 \concat { "G" } \fret-diagram-terse "3;x;o;o;3;x;" }
  \hspace #2
  \center-column { \override #'(font-name . "songbook") \fontsize #2 \concat { "E" \raise #0.8 \fontsize #-3 "7" "/G#" } \fret-diagram-terse "4;x;o;4;o;o;" }
  \hspace #2
  \center-column { \override #'(font-name . "songbook") \fontsize #2 \concat { "G" \raise #0.8 \fontsize #-3 "7" } \fret-diagram-terse "3;2;3;o;3;x;" }
}
