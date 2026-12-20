\include "macros.ly"
\version "2.24.2"

\markup \override #'(fret-diagram-details . ((finger-code . none) (number-type . arabic))) \override #'(size . 1.6) \line {
  \center-column { \fontsize #3 \bold "F" \fret-diagram-terse "1;3;3;2;1;x;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Am/E" \fret-diagram-terse "x;x;2;2;1;o;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Dm" \fret-diagram-terse "x;x;o;2;3;1;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Dm7/C" \fret-diagram-terse "x;3;x;2;1;1;" }
}
