\include "macros.ly"
\version "2.24.2"

% Badinerie, J.S. Bach (Suite orchestrale n°2 en si mineur, BWV 1067), d'apres des captures de tablature.
% Accordage standard, sans capo. Mesures en 4/4, comme sur les captures.
motif = \absolute {
  b'8\1 d''16\1 b'16\1 fis'8\2 b'16\1 fis'16\2 d'8\3 fis'16\2 d'16\3 b4\4 |
}

% Analyse harmonique de la melodie seule (pas la basse continue de Bach).
harmonies = \chordmode {
  b1:m | b2:m fis4:7 b:m | b1:m |
  d2 b4:m cis:7 | fis2:m d4 cis:7 |
  fis2:m cis:7 | fis4:m b:m fis:m d | b4:m fis:m cis:7 fis:m |
  fis1:m |
}

riff = \absolute {
  \motif
  fis16\4 b16\3 d'16\3 b16\3 cis'16\3 b16\3 cis'16\3 b16\3 ais16\3 cis'16\3 e'16\2 cis'16\3 d'8\2 b8\3 |
  \motif
  d'16\3 cis'16\3 d'8\3 d'16\3 cis'16\3 d'4\3 b'16\1 d'32\3 e'32\3(^"P" d'8\3) cis'8\3 |
  fis'16\3 eis'16\3 fis'8\3 fis'16\3 eis'16\3 fis'4\3 d''16\1 fis'32\3 gis'32\3(^"P" fis'8\3) eis'8\3 |
  cis'16\4 fis'16\3 a'16\3 fis'16\3 gis'16\3 fis'16\3 gis'16\3 fis'16\3 eis'16\3 gis'16\2 b'16\2 gis'16\2 a'16\2 gis'16\2 a'16\2 gis'16\2 |
  fis'16\3 a'16\2 fis'16\3 eis'16\3 fis'16\3 b'16\2 fis'16\3 eis'16\3 fis'16\3 cis''16\2 fis'16\3 eis'16\3 fis'16\3 d''16\1 fis'16\3 eis'16\3 |
  fis'16\3 d''16\1 cis''16\1 b'16\2 cis''16\1 a'16\2 gis'16\2 fis'16\3 a'16\2 a'16\2 gis'32\2(^"H P" a'32\2 gis'16\2) fis'4\3~ |
  fis'4\3 r4 r2 \bar "|."
}

%% Nombre de mesures en 4/4 : pour les marques de temps.
nbbars = 9

\score {
  <<
    \new ChordNames \with { chordChanges = ##t } \harmonies
    \new TabStaff {
      \tabFullNotation
      \tempo 4 = 111
      \override Score.BarNumber.break-visibility = ##(#t #t #t)
      \set Score.barNumberVisibility = #all-bar-numbers-visible
      \riff
    }
    \new Dynamics { \songbookBeatMarks \nbbars }
    \new Dynamics { \songbookBeatShade \nbbars }
  >>
  \layout { }
}
