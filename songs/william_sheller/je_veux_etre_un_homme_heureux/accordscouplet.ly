\include "macros.ly"
\version "2.24.2"

\markup \override #'(fret-diagram-details . ((finger-code . none) (number-type . arabic))) \override #'(size . 1.6) \line {
  \center-column { \fontsize #3 \bold \concat { "B" \flat "6" } \fret-diagram-terse "x;x;3;3;3;3;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Gm7" \fret-diagram-terse "3;5;3;3;3;x;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Gdim" \fret-diagram-terse "x;x;2;3;2;3;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Dm/F" \fret-diagram-terse "x;x;3;2;3;1;" }
}
