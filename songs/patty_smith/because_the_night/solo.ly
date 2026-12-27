\version "2.24.0"

%% Number of 4/4 bars covered by the beat marks and the MIDI drums.
nbbars = 9

\header {
  title = "solo"
  instrument = "guitare"
  tagline = ##f
}

%% songtempo (from song.yml) and the shared library ../../songbook.ily
\include "macros.ly"

songTempo = { \tempo 4 = \songtempo }

harmonies = \chordmode {
  g2 a2 | d2 a2 | b2:m g2 | g2 a2 |
  d2 g2 | g2 a2 | g1 | g1 |
  d2 a2 | % 1re mesure du pont
}

melody = {
  \time 4/4
  \songTempo
  %% bar numbers of the song, on every bar: the solo section starts at bar 57
  \set Score.currentBarNumber = #57
  \set Score.barNumberVisibility = #all-bar-numbers-visible
  \override Score.BarNumber.break-visibility = ##(#f #t #t)
  \bar ""
  %% without a minimum length the glissando is too short to be printed
  \override Glissando.minimum-length = #4
  \override Glissando.springs-and-rods = #ly:spanner::set-spacing-rods
  \override Glissando.thickness = #2
  \absolute {
    % mes 1
    d8\5 d16\5 d16\5
    d16\5 d16\5 d16\5 d16\5
    d16\5 d16\5 d16\5 d16\5
    d16\5 d16\5 d8\5
    |
    % mes 2
    d8\5 e8\5 \glissando fis8\5 a8\4 b8\4 d'8\3 e'8\3 d'8\3
    |
    % mes 3
    e'4.\3 \bendAfter #+8
    e'2\3 \bendAfter #+8
    e'8\3 \bendAfter #+8 ~
    |
    % mes 4
    e'8 \3 d'8\3 a'4\2 \bendAfter #+8 a'4.\2 a'8\2 \bendAfter #+8 ~
    |
    % mes 5
    a'8\2 fis'8\2 e'16\3 \glissando fis'16\3 e'8\3 d'8\3 b8\4 d'8\3 e'8\3
    |
    % mes 6
    e'4\3 \bendAfter #+8
    e'4\3 \bendAfter #+8
    e'4.\3
    e8\5 \glissando
    |
    % mes 7
    fis8\5 a4\4 b4\4 d'4\3 e'8\3
    |
    % mes 8
    fis'8\2 a'4\2 b'4\1 d''4\1 e''8\1
    |
    % mes 9
    e''1\1 \bendAfter #+8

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
