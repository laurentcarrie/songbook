\include "macros.ly"
\version "2.24.2"

% A Day in the Life, The Beatles (arr. Dominic Miller) : d'apres la tablature du reel (lien dans body.tex).
mesureDo = \absolute {
  c8\5 g\3 b\2(^"H" c'\2) <f\4 b\2>8 a16\3 g\3 \parenthesize g16\3(^"H P" a\3 g8\3) |
}

riff = \absolute {
  g,8\6 b\3 d'\2 b16\3 e'\1 fis,8\6 b16\3 d'\2~ d'\2 e'8\1 b16\3 |
  e4..\4 <\parenthesize e\4 \parenthesize b\2>16(^"P" d2\4) |
  c8\5 g\3 b\2(^"H" c'16\2) b\2 b,8\5 a\3 g\3(^"H" a\3) |
  <a,\5 e\4>8 b16\3 b16\3~ b4.\3 <b\3 c'\2 e'\1>16(^"P" a\3) <b\3 c'\2 e'\1>16(^"P" a8\3) g16\3 |
  g,8\6 b\3 d'\2 b16\3 e'\1 b,8\5 b16\3 d'\2~ d'\2 e'8\1 b16\3 |
  e4\4 g8\3 b\2 d\4 g\3 b\2 g\3 |
  \mesureDo
  e4\4 b8\2 g\3~ g\3 d\4 g\3 b\2 |
  \mesureDo
  e4.\4 e16\4(^"P" d\4) c4.\5 d8\4 \bar "|."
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
