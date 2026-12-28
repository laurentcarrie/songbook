\include "macros.ly"
\version "2.24.2"

% Do It Again, Steely Dan : intro, d'apres des captures de tablature (capo case 3).
% Les frettes sont celles des captures, comptees a partir du capo.
riff = \absolute {
  r2 a,8\5(^"H" b,8\5) d8\4(^"H" e8\4) |
  e,4\6 <d'\2 g'\1>4 e,8\6 <b\2 e'\1>8 e,8\6 <a\3 d'\2>8 |
  e,4\6 <b\2 e'\1>4 <d'\2 g'\1>8 <b\2 e'\1>8 e,8\6 <a\3 d'\2>8 |
  e,4\6 <b\2 e'\1>4 <d'\2 g'\1>8 <b\2 e'\1>8 e,8\6 e8\4 |
  e,4\6 <a\3 d'\2 e'\1>4 e,8\6 <a\3 d'\2 e'\1>8 e,4\6 |
  <a,\5 e\4 g\3 c'\2 e'\1>2 <b,\5 fis\4 a\3 d'\2 fis'\1>2 \bar "|."
}

%% Nombre de mesures en 4/4 : pour les marques de temps.
nbbars = 6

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
