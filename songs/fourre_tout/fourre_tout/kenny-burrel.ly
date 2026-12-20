\include "macros.ly"
\version "2.24.2"

% Midnight Blue, Kenny Burrel : premieres mesures.
% Guitare, accordage standard : les notes sont sur les cordes si, sol, re (lignes 2, 3, 4 de la tablature), soit Fm Gm Ab Gm.
accords = \relative c {
  \repeat volta 2 {
    \bar ".|:" r8 <f\4 aes\3 c\2>8-. r4 <g\4 bes\3 d\2>8-. r r4 |
    <aes\4 c\3 es\2>8-. r r <g\4 bes\3 d\2>8-. r2 |
  }
}

% Mesures suivantes : numeros de cordes 2 = si, 3 = sol, 4 = re.
suite = {
  f4\4 aes8\3 f\4 \tuplet 3/2 { \acciaccatura { bes8\3\glissando } c'8\3( bes\3 aes\3) } f8\4 es\4 |
  f4\4 r8 <es'\2 bes\3 e\4>8 r f\4 aes\3 \acciaccatura { bes8\3\glissando } c'\3~ |
  c'4\3 es'8\2 f'\2 bes16\3( b\3 bes\3) aes\4 f8\4 es\4 |
  f4\4 r8 <es'\2 bes\3 e\4>8 r2 |
  % mesures 7 et 8 : comme 3 et 4
  f4\4 aes8\3 f\4 \tuplet 3/2 { \acciaccatura { bes8\3\glissando } c'8\3( bes\3 aes\3) } f8\4 es\4 |
  f4\4 r8 <es'\2 bes\3 e\4>8 r f\4 aes\3 \acciaccatura { bes8\3\glissando } c'\3~ |
  % mesures 9 et 10
  c'4\3 es'8\2 f'\2 bes16\3( b\3 bes\3) aes\4 f8\4 es\4 |
  f4\4 r4 r8 c'8\4 f'\3 <cis'\4 f'\3 ais'\2 dis''\1>~ |
  % mesures 11 a 13 : accords tenus (blanche), liés d'une mesure a l'autre
  <cis'\4 f'\3 ais'\2 dis''\1>2 r8 cis''8\1 dis''\1 <bes\4 e'\3 gis'\2 cis''\1>~ |
  <bes\4 e'\3 gis'\2 cis''\1>2 r8 c''8\1 cis''\1 <bes\4 es'\3 gis'\2 c''\1>~ |
  <bes\4 es'\3 gis'\2 c''\1>2 r4 f'8\3 <bes\4 d'\3 gis'\2>~ |
  % mesures 14 et 15
  <bes\4 d'\3 gis'\2>4 r4 r8 c'8\3 f'\2 <gis\4 cis'\3 f'\2 c''\1>~ |
  <gis\4 cis'\3 f'\2 c''\1>2 r8 ais'8\1 c''\1 <fis\4 b\3 dis'\2 ais'\1>~ |
  % mesures 16 et 17
  <fis\4 b\3 dis'\2 ais'\1>2 r8 gis'8\1 ais'\1 <f\4 a\3 dis'\2 gis'\1>~ |
  <f\4 a\3 dis'\2 gis'\1>4 f'8\1 dis'\2 c'\2 dis'\2 f'\1 f'\1 |
  % mesure 18 : let ring
  r8 c8\5^\markup \italic "let ring" e\4 <bes\3 dis'\2>~ <bes\3 dis'\2>2 \bar "|."
}

%% Nombre de mesures en 4/4 (reprise comptee une fois) : pour les marques de temps.
nbbars = 18

\score {
  <<
    \new TabStaff {
      \tabFullNotation
      \tempo 4 = 145
      \override Score.BarNumber.break-visibility = ##(#t #t #t)
      \set Score.barNumberVisibility = #all-bar-numbers-visible
      \accords \suite
    }
    \new Dynamics { \songbookBeatMarks \nbbars }
    \new Dynamics { \songbookBeatShade \nbbars }
  >>
  \layout { }
}
