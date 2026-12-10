\version "2.24.0"

\header {
  %% title = "One of us"
  subtitle = "Solo"
  %% composer = "Joan Osborne"
  %% instrument = "guitare électrique"
  %% tagline = ##f
}

\include "defs.ly"

\paper { #(set-paper-size "a4") }

melody = {
  \key a \major
  \time 4/4
  \songTempo
  \set Score.currentBarNumber = #69
  %% mesure 69
  \mark \markup{\with-color #blue "pré refrain"}
  cis'8\3 d8\5 fis8\4 cis'8\3 d8\5 fis8\4 cis'8\3 d16\5\glissando dis16\5 |
  %% mesure 70
  cis'8\3 cis'8\3 cis'16\3\^ d'16\3\^ \tuplet 3/2 { cis'16\3( b16\3 a16\3) } b8\3 <b\3 e\4>8 <b\3 e\4>8 <a\3 fis\4 d\5>8 |
  %% mesure 71
  cis'8\3 d8\5 fis8\4 cis'8\3 d8\5 fis8\4 cis'8\3 d16\5\glissando dis16\5 |
  %% mesure 72
  cis'8\3 cis'8\3 cis'16\3\^ d'16\3\^ \tuplet 3/2 { cis'16\3( b16\3 a16\3) } b8\3 <b\3 e\4>8 <b\3 e\4>8 <a\3 fis\4 d\5>8 |
  %% mesure 73
  <cis'\3 fis\4 d\5>8 cis'8\3 cis'16\3( b16\3) a16\3 a16\3 cis'16\3 cis'16\3 e'16\2 e'16\2 <e'\2 a\3>8 d16\5 <e'\2 a\3>16 |
  %% mesure 74
  fis'8\2 fis'8\2\glissando gis'8\2 gis'8\2 gis'16\2\glissando a'16\2 a'8\2 b'8\2 b'16\2\glissando cis''16\2 |
  %% mesure 75
  \mark \markup{\with-color #blue "refrain"}
  <fis'\1 cis''\2>8 <fis'\1 cis''\2>8 <fis'\1 cis''\2>8 cis''16\2 fis'16\1 <fis'\1 cis''\2>16 b'16\2 <fis'\1 b'\2>8 <fis'\1 b'\2>8 a'16\2 <fis'\1 a'\2>16 |
  %% mesure 76
  <fis'\1 a'\2>16 gis'16\2 <fis'\1 gis'\2>16 <fis'\1 gis'\2>16 <fis'\1 gis'\2>16 fis'16\2 <fis'\1 e'\2>8 <fis'\1 fis'\2>8 <fis'\1 e'\2>8 <fis'\1 cis'\2 c'\3>8( \tuplet 3/2 { b16\3 cis'16\3 b16\3)\glissando } |
  %% mesure 77
  cis'8\3 cis'8\3 cis'8.\3 cis'16\3 cis'16\3\glissando b16\3 b8\3 b8\3 <cis'\2 a\3 e\4>8 |
  %% mesure 78
  \tempo 4=60 <a\3 a\4>8. a16\3 a16\4 gis16\4 <a\3 fis\4>16( e16\4) fis16\4\^ gis16\4 e8\4 <fis'\1 e'\2 b\3>8 b16\3 a16\3 |
  %% mesure 79
  fis8\4 fis'16\1 fis'16\1 a8\3 <cis''\2 b'\3>8 <fis''\1 cis'\2 a\3>8 <cis''\2 a\3>16 <fis'\1 cis'\2>16 <cis'\2 a\3>8 \songTempo b16\3\^ cis'16\3 |
  %% mesure 80
  fis'8\1 cis'8\2 b'16\3\^ cis''16\3 fis''8\1 b'16\3\^ cis''16\3\^ b'8\3 b'8\3 a'16\3 b'16\3 |
  %% mesure 81
  <cis''\2 b'\3>16 cis''16\2 cis''16\2 cis''16\2 b'16\3~ b'16\3~ b'16\3 a'16\3 <e''\2 b'\3\^>8 <e''\2 cis''\3\^>8 <e''\2 b'\3>16 <e''\2 b'\3>16 <e''\2 b'\3>16 a'16\3 |
  %% mesure 82
  <a''\1 a'\3>8 <a''\1 a'\3>16 <a''\1 a'\3>16 <a''\1 a'\3>16\glissando <gis''\1 gis'\3>16 <gis''\1 gis'\3>16 <gis''\1 gis'\3>16 <gis''\1 gis'\3>16\glissando <fis''\1 fis'\3>16 <fis''\1 fis'\3>16\glissando <e''\1 e'\3>16 <e''\1 e'\3>8 <e''\1 e'\3>8 |
  \bar "|."
}

%% Chords of the song, bar by bar (see the solo section of song.yml).
songChords = \chordmode {
  %% mesure 69
  e1
  %% mesure 70
  fis1
  %% mesure 71
  e1
  %% mesure 72
  fis1
  %% mesure 73
  e1
  %% mesure 74
  fis1
  %% mesure 75
  gis2:m e2
  %% mesure 76
  b2 fis2
  %% mesure 77
  gis2:m e2
  %% mesure 78
  b2 fis2
  %% mesure 79
  gis2:m e2
  %% mesure 80
  b2 fis2
  %% mesure 81
  gis2:m e2
  %% mesure 82
  b2 fis2
}

\score {
  <<
    \new ChordNames \songChords
    \new TabStaff {
      \tabDurations
      %% tabDurations hides the tuplet brackets and numbers: restore them.
      \revert TabStaff.TupletBracket.stencil
      \revert TabStaff.TupletNumber.stencil
      %% Make the slides (glissando) visible: thicker and longer line.
      \override TabStaff.Glissando.thickness = #3
      \override TabStaff.Glissando.minimum-length = #4
      \override TabStaff.Glissando.springs-and-rods = #ly:spanner::set-spacing-rods
      %% The solo is written in the original key: play it one tone higher.
      \transpose c d \melody
    }
    \new Dynamics { \songbookBeatMarks 12 }
  >>
  \layout {}
}

%% Separate score for the MIDI, kept out of the \layout score.
\score {
  \unfoldRepeats \new TabStaff { \transpose c d \melody }
  \midi {}
}
