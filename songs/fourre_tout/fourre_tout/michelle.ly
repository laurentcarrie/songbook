\include "macros.ly"
\version "2.24.2"

% Michelle, The Beatles (arr. Dominic Miller) : d'apres la tablature du reel (lien dans body.tex).
% Capo 1 : non ecrit dans le reel, deduit du son (un demi-ton au-dessus de la tablature).
% Le rythme vient du curseur de la tablature et du son (noire = 122 environ).
riff = \absolute {
  <e\5 e'\3>4^\markup \bold "Capo 1" b'\1 <b,\6 dis'\3> b'\1 |
  <e\5 d'\3>4 b'\1 <b,\6 cis'\4> b'\1 |
  e4\5 <c'\4 b'\1> a'\2 g'\2 |
  <b,\6 b\4 dis'\3 fis'\2>2 <b\4 dis'\3 fis'\2 b'\1>8 <b\4 dis'\3 fis'\2 b'\1>8 <b\4 dis'\3 fis'\2 b'\1>4 |
  <e\4 b\2>4 gis\3 <b,\5 b\2> gis\3 | \break
  a,4\5 <e\4 c'\2> g2\3 |
  <d\5 fis\4>4 b\2 fis\4 fis\4 |
  <cis\5 e\4>4 g\3 ais\3 g\3 |
  <b,\5 fis\4>2 <cis\5 e\4>4 g\3 |
  <b,\5 fis\4>4 b,\5 cis\5 dis\4 \bar "|."
}

%% Nombre de mesures en 4/4 : pour les marques de temps.
nbbars = 10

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
