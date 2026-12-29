\include "macros.ly"
\version "2.24.2"

% Band on the Run, Wings : d'apres la tablature du reel (lien dans body.tex).
slideTo = \once \set glissandoMap = #'((1 . 0))

couplet = \absolute {
  a,8\5 <e\4 c'\3>16 <e\4 c'\3>16 \slideTo <e\4 c'\3>16(\glissando^\markup "sl." b16\3) <e\4 b\3>16 <e\4 b\3>8 <e\4 a\3>16 <e\4 a\3>8 <e\4 a\3>4 |
}
debutB = \absolute {
  a,8\5 <fis\4 d'\3>16 <fis\4 d'\3>16 <fis\4 d'\3>16 <fis\4 d'\3>16 <fis\4 d'\3>16 <fis\4 d'\3>16~ <fis\4 d'\3>16\glissando^\markup "sl." <d\4 b\3>16
}

riff = \absolute {
  \couplet
  \debutB <d\4 b\3>8 <d\4 b\3>4 |
  \couplet
  \debutB <d\4 b\3>8 <d\4 b\3>8 <e\4 c'\3>16 <e\4 c'\3>16 |
  \once \set glissandoMap = #'((2 . 0)) <a,\5 e\4 c'\3>16^(\glissando^\markup "sl." b16\3) <e\4 b\3>16 <e\4 b\3>8 <e\4 a\3>16 <e\4 a\3>2~ q8 |
  g,8\6(\glissando^\markup "sl." a,8\6) c8\5 d8\5(\glissando^\markup "sl." e8\5) g8\4 <d\5 a\4 d'\3>4~ |
  <d\5 a\4 d'\3>8 <d\5 a\4 d'\3>4. <c\5 g\4 c'\3>2 |
  r4 g,8\6 a,8\5 <c\5 g\4 c'\3>4 g,8\6 a,8\5 |
  <c\5 e\4 g\3 c'\2 e'\1>1 |
  <c\5 f\4 a\3 c'\2 e'\1>1 \bar "|."
}

%% Nombre de mesures en 4/4 : pour les marques de temps.
nbbars = 10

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

% mesures 9 et 10
\markup \override #'(fret-diagram-details . ((finger-code . none) (number-type . arabic))) \override #'(size . 1.9) \line {
  \center-column { \fontsize #3 \bold "C/G" \fret-diagram-terse "3;3;2;o;1;o;" }
  \hspace #2
  \center-column { \fontsize #3 \bold "Fmaj7/C" \fret-diagram-terse "x;3;3;2;1;o;" }
}
