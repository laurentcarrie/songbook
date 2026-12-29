\include "macros.ly"
\version "2.24.2"

% Octopus's Garden, The Beatles : intro, d'apres la tablature du reel (lien dans body.tex).
riff = \absolute {
  b16\4(^"H" cis'\4) e'\3(^"H" fis'\3^"sl."\glissando gis'\3) b'\2(^"H P" cis''\2 b'\2) gis'\3(^"sl."\glissando fis'\3)
  e'8\3 \grace { fis'16\3(^"sl."\glissando } gis'4\3)\bendAfter #-4 |
  b8\4(^"H" cis'\4) e'\3(^"H" fis'\3^"sl."\glissando gis'\3) e''\1 cis''\2(^"P" b'\2) |
  gis'8\3(^"sl."\glissando fis'\3^"P" e'4\3) <fis'\3 a'\2>4\bendAfter #-4 <g'\3 ais'\2>4^\markup "/"\bendAfter #-4 |
  <gis'\3 b'\2>4^\markup "/" cis''16\2(^"P" b'\2) gis'\3(^"sl."\glissando fis'\3) e'8\3 e'\3 fis'16\3(^"P" e'\3) cis'\4(^"P" b\4) |
  gis16\5(^"sl."\glissando fis\5) e8\5 e\5 fis4\5 b,8\6^\markup "/" b,4\6^\markup "/" |
  <e\5 b\4 e'\3 gis'\2>1 \bar "|."
}

%% Nombre de mesures en 4/4 : pour les marques de temps.
nbbars = 6

\score {
  <<
    \new TabStaff {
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
