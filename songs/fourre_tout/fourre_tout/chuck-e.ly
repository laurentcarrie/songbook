\include "macros.ly"
\version "2.24.2"

% Chuck E.'s in Love, Rickie Lee Jones : riffs, d'apres des captures de tablature.
% mesures 2 et 6 : les doubles/triples notes commencent apres 3 croches de silence.
riff = \absolute {
  a,4. c8\5(^"H" cis8\5) e8\4 fis8\4 a8\3 |
  r4 r8 <g\4 cis'\3>8(^\markup \italic "sl."\glissando <fis\4 c'\3>8\glissando <g\4 cis'\3>8\glissando <fis\4 c'\3>8\glissando <g\4 cis'\3>8) |
  a,4. c8\5(^"H" cis8\5) e8\4 fis8\4 a8\3 |
  a4\3 b8\3(^\markup \italic "sl."\glissando cis'8\3) a8\3 b8\3 fis8\4 r8 |
  a4.\3 c8\5(^"H" cis8\5) e8\4 fis8\4 a8\3 |
  r4 r8 <g\4 cis'\3 e'\2>8(^\markup \italic "sl."\glissando <fis\4 c'\3 dis'\2>8\glissando <g\4 cis'\3 e'\2>8\glissando <fis\4 c'\3 dis'\2>8\glissando <g\4 cis'\3 e'\2>8) |
  a,4. c8\5(^"H" cis8\5) e8\4 fis8\4 a8\3 |
  c1\5^\markup \italic "vibrato" \bar "|."
}

%% Nombre de mesures en 4/4 : pour les marques de temps.
nbbars = 8

\score {
  <<
    \new TabStaff {
      \tabFullNotation
      \override Glissando.minimum-length = #4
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
