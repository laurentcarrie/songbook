\include "macros.ly"
\version "2.24.2"

% Ramble On, Led Zeppelin : motif de 2 mesures joue en boucle, d'apres la tablature du reel (lien dans body.tex).
% La tablature ne donne pas le rythme : il est estime d'apres le son du reel (noire = 100 environ).
riff = \absolute {
  \bar ".|:"
  <e\5 b\4 e'\3 gis'\2>4^"E" <e\5 b\4 e'\3 gis'\2>8 <e\5 a\4 d'\3 fis'\2>8^"D/E"
  <e\5 a\4 d'\3 fis'\2>8 <fis\5 a\4 e'\3 fis'\2>8^"F#m7" <fis\5 a\4 e'\3 fis'\2>4 |
  <a,\5 a\4 cis'\3 e'\2>8^"A" <a,\5 a\4 cis'\3 e'\2>8 <a,\5 a\4 d'\3 e'\2>8^"Asus4" <a,\5 a\4 d'\3 e'\2>8
  <a,\5 a\4 d'\3 e'\2>8. <e\5 a\4 cis'\3 e'\2>16^"A/E" <e\5 a\4 cis'\3 e'\2>8 <e\5 a\4 cis'\3 e'\2>8 \bar ":|."
}

%% Nombre de mesures en 4/4 : pour les marques de temps.
nbbars = 2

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
