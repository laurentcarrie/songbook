\include "macros.ly"
\version "2.24.2"

\markup \override #'(fret-diagram-details . ((finger-code . none) (number-type . arabic))) \override #'(size . 1.6) \line {
  \center-column { \fontsize #3 \bold "Dm" \fret-diagram-terse "x;x;o;2;3;1;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Gm6" \fret-diagram-terse "x;x;2;3;3;3;" }
}
