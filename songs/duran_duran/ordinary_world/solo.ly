\version "2.24.0"

%% Number of 4/4 bars covered by the beat marks and the MIDI drums.
nbbars = 5

\header {
  title = "solo"
  instrument = "guitare"
  tagline = ##f
}

%% songtempo (from song.yml) and the shared library ../../songbook.ily
\include "macros.ly"

songTempo = { \tempo 4 = \songtempo }

harmonies = \chordmode { e1 | b1 | fis1:m | d2 a2 | }

% Transcrit de l'enregistrement guitare-20261226-205326.wav (33,6 s à 43 s).
melody = {
  \time 4/4
  \songTempo
  %% bar numbers of the song, on every bar: the solo section starts at bar 51
  \set Score.currentBarNumber = #50
  \set Score.barNumberVisibility = #all-bar-numbers-visible
  \override Score.BarNumber.break-visibility = ##(#f #t #t)
  \bar ""
  %% without a minimum length the glissando is too short to be printed
  \override Glissando.minimum-length = #4
  \override Glissando.springs-and-rods = #ly:spanner::set-spacing-rods
  \override Glissando.thickness = #2
  \absolute {
  r4 r4 r4 r16 e''16\1 e''16\1 e''16\1   
  |
  e''16\1 \glissando dis''16\1 dis''16\1 dis''16\1  
  dis''16\1 \glissando cis''16\1 cis''16\1  cis''16\1 
  cis''16\1 \glissando b'16\1 b'8\1 ~
  b'16\1 \glissando fis''16\1 fis''16\1 fis''16\1
  |
  fis''16\1 \glissando e''16\1 e''16\1 e''16\1
  e''16\1 \glissando dis''16\1 dis''16\1 dis''16\1
  dis''16\1 \glissando cis''16\1  cis''16\1 cis''16\1 ~
  cis''16\1 b'16\1 b'16\1 r16
  |
  b'16\1 r16 e'16\2 b'16\1
  r16 e'16\2 b'16\1 r16
  e'16\2 b'16\1  r8
  r8 b'16\1 e'16\2 
  |
  a'8\1 r8
  r16 e'16\2 a'16\1 ~ a'16\1
  r8 r8
  r8 r8
  |
  % c''16\1 \glissando b'16\1  fis''8\1 fis''16\1 fis''16\1 |
  % e''8\1 e''16\1 e''16\1  dis''16\1 dis''8\1 dis''16\1  cis''16\1 cis''16\1 cis''8\1  cis''8\1 r16 b'16\1 |
  % b'16\1 e'16\2 b'8\1  e'16\2 b'8\1 ais'32\1 a'32\1  r4 r4 |
  }
}

\score {
  <<
    \new ChordNames \harmonies
    \new TabStaff { \tabDurations \melody }
    \new Dynamics { \songbookBeatMarks \nbbars }
    \new Dynamics { \songbookBeatShade \nbbars }
  >>
  \layout {}
}

\score {
  \unfoldRepeats <<
    \new TabStaff \with { midiInstrument = "electric guitar (clean)" } \melody
    %% MIDI balance, \midi score only. Default velocity is 90/127.
    \new DrumStaff \with {
      midiMinimumVolume = #0.9
      midiMaximumVolume = #1.0
    } { \songbookDrums \nbbars }
  >>
  \midi {}
}
