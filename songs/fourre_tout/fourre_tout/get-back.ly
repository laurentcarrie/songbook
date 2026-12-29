\include "macros.ly"
\version "2.24.2"

% Get Back, The Beatles : solo, d'apres des captures de tablature.
% Bends : \bendAfter, comme dans Because the Night, avec la hauteur en texte.
riff = \absolute {
  r2 fis'16\3^\markup "/" a'8\2 a'16\2 a'8\2 b'16\2 b'16\2~ |
  b'8\2\bendAfter #+8 ^\markup "full" e''4\1 b'4\2(\bendAfter #+8 ^\markup "full" a'8\2) fis'8\3 a'8\2\bendAfter #-4 |
  fis8\5^\markup "/" a8\4 b8\4 d'4\3 c'8\3 a8\4 c'8\3~ |
  c'2\3\bendAfter #+3 ^\markup "1/4" <g,\6 b,\5 d\4 g\3 d'\2 g'\1>4 <d\4 a\3 d'\2 fis'\1>4 |
  fis'16\3^\markup "/" a'16\2 a'8\2 a'8\2 a'8\2 a'8\2 a'8\2 a'8\2 b'8\2 |
  b'8\2\bendAfter #+8 ^\markup "full" e''4\1 b'4\2(\bendAfter #+8 ^\markup "full" a'8\2) fis'8\3 a'8\2\bendAfter #-4 |
  fis8\5^\markup "/" a8\4 b8\4 d'4\3 c'8\3 a8\4 c'8\3~ |
  c'8\3 fis'8\2\bendAfter #+5 ^\markup "1/2" e'16\2 a16\4 c'8\3 d'8\3\bendAfter #+8 ^\markup "full" c'16\3 a16\4 c'8\3 e,8\6 |
  <a,\6 e\5>8 a,8\6 <a,\6 fis\5>8 a,8\6 <a,\6 e\5>8 a,8\6 <a,\6 fis\5>8 a,8\6 \bar "|."
}

%% Nombre de mesures en 4/4 : pour les marques de temps.
nbbars = 9

\score {
  <<
    \new TabStaff {
      \tabFullNotation
      \override Score.BarNumber.break-visibility = ##(#t #t #t)
      \set Score.barNumberVisibility = #all-bar-numbers-visible
      \riff
    }
    \new Dynamics { \songbookBeatMarks \nbbars }
    \new Dynamics { \songbookBeatShade \nbbars }
  >>
  \layout { }
}
