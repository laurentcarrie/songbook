\include "macros.ly"
\version "2.24.2"

% Do It Again : accords, positions comptees a partir du capo (case 3).
\markup \override #'(fret-diagram-details . ((finger-code . none) (number-type . arabic))) \override #'(size . 1.9) \line {
  \center-column { \fontsize #3 \bold "Am7" \fret-diagram-terse "x;o;2;o;1;o;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Bm7" \fret-diagram-terse "x;2-(;4;2;3;2-);" }
  \hspace #2
  \center-column { \fontsize #3 \bold "C" \fret-diagram-terse "x;3;2;o;1;3;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Bm7" \fret-diagram-terse "x;2-(;4;2;3;2-);" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Em" \fret-diagram-terse "o;2;2;o;o;o;" }
}
