\include "macros.ly"
\version "2.24.2"

\markup \override #'(fret-diagram-details . ((finger-code . none) (number-type . arabic))) \override #'(size . 1.9) \line {
  \center-column { \fontsize #3 \bold "Am" \fret-diagram-terse "x;o;2;2;1;x;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Am(maj7)" \fret-diagram-terse "x;o;2;1;1;x;" }
  \hspace #2
  \center-column { \fontsize #3 \bold \concat { "B" \flat "/A" } \fret-diagram-terse "x;o;o;3;3;x;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "D/A" \fret-diagram-terse "x;o;4;2;3;x;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "G" \fret-diagram-terse "3;x;o;o;3;x;" }
  \hspace #2
  \center-column { \fontsize #3 \bold \concat { "B" \flat } \fret-diagram-terse "x;1;3;3;3;x;" }
}
