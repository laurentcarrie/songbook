\include "macros.ly"
\version "2.24.2"

% Can't Find My Way Home, Blind Faith : d'apres la tablature du reel (lien dans body.tex). Drop D.
% Rythme approche : deduit de l'espacement des chiffres.
riff = \absolute {
  fis8\4 g8\3(^"H" a8\3) d'4\2 g'16\1(^"P" fis'16\1) d'4\2 |
  d'4\2 c'8\2 ais8\3 a4\3 fis16\4 g16\3 a8\3 |
  c'16\3(^"P" b16\3) a8\3~ a16\3(^"P" g16\3) f8\4 g8\3(^"H P" a16\3 g16\3) dis16\4(^"P" d16\4) c8\5 |
  d8\4 a,8\5 c8\5\bendAfter #+3 ^\markup "1/4" d16\4 c16\5 d4\4 g16\3 a16\3 d'8\2~ |
  d'8\2 a16\3 fis'8\1 a16\3 g'8\1 g'8\1 fis'16\1 d'16\2 d'16\2(^"sl."\glissando e'16\2) d'8\2 |
  r8 g'16\1(^"P" fis'16\1) g'16\1 a'8\1 fis'8\1 g'16\1(^"P" fis'16\1) \deadNote d'16\2 e'8\1 a16\3(^"H" b16\3) |
  a8\3 a16\3 b16\3 c'16\3 b16\3~ b16\3(^"P" a16\3 g8\3)^"P" g16\3(^"H" a16\3) f4\4\bendAfter #+3 ^\markup "1/4" |
  d4\4 b,8\5 a,8\5 f,8\6\bendAfter #+3 ^\markup "1/4" d,8\6 d4\4 \bar "|."
}

%% Nombre de mesures en 4/4 : pour les marques de temps.
nbbars = 8

\markup \italic "Accordage drop D (mi grave descendu en ré)."

\score {
  <<
    \new TabStaff \with { stringTunings = #guitar-drop-d-tuning } {
      \tabFullNotation
      \override Glissando.minimum-length = #3
      \override Glissando.springs-and-rods = #ly:spanner::set-spacing-rods
      \override Score.BarNumber.break-visibility = ##(#t #t #t)
      \set Score.barNumberVisibility = #all-bar-numbers-visible
      \riff
    }
    \new Dynamics { \songbookBeatMarks \nbbars }
    \new Dynamics { \songbookBeatShade \nbbars }
  >>
  \layout { }
}
