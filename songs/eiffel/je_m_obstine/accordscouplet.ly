\include "macros.ly"
\version "2.24.2"

\markup \override #'(fret-diagram-details . ((finger-code . none) (number-type . arabic))) \override #'(size . 1.9) \line {
  \center-column { \fontsize #3 \bold "Cm6" \fret-diagram-terse "x;3;1;2;4;x;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "variante" \fret-diagram-terse "5;6;7;8;x;x;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Am" \fret-diagram-terse "x;o;2;2;1;o;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "G" \fret-diagram-terse "3;x;o;o;3;x;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "C" \fret-diagram-terse "x;3;5;5;5;x;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "E" \fret-diagram-terse "o;2;2;1;o;o;" }
  \hspace #2
  \center-column { \fontsize #3 \bold \concat { "E(" \flat "6)" } \fret-diagram-terse "o;2;2;1;1;x;" }
}
