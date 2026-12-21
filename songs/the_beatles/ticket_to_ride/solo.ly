\version "2.24.0"

%% Number of 4/4 bars covered by the beat marks and the MIDI drums.
nbbars = 2

\header {
  title = "solo"
  instrument = "guitare"
  tagline = ##f
}

\include "../../songbook.ily"

#(use-modules (ice-9 rdelim) (ice-9 regex))
#(define (songbook-yml-tempo)
   (if (file-exists? "song.yml")
       (call-with-input-file "song.yml"
         (lambda (port)
           (let loop ((line (read-line port)))
             (cond ((eof-object? line) 100)
                   ((string-match "^ *tempo: *([0-9]+)" line)
                    => (lambda (m) (string->number (match:substring m 1))))
                   (else (loop (read-line port)))))))
       100))
#(if (file-exists? "macros.ly")
     (ly:parser-include-string "\\include \"macros.ly\"")
     (ly:parser-define! 'songtempo (songbook-yml-tempo)))

songTempo = { \tempo 4 = \songtempo }

harmonies = \chordmode { d1 d1 }

%% Lick at the end of the bridge (bars 40-41), transcribed by ear from a recording.
melody = {
  \clef "treble_8"
  \time 4/4
  \songTempo
  %% bar numbers of the song, on every bar
  \set Score.currentBarNumber = #40
  \set Score.barNumberVisibility = #all-bar-numbers-visible
  \override Score.BarNumber.break-visibility = ##(#f #t #t)
  \bar ""
  %% without a minimum length the line is too short to be printed
  \override Glissando.minimum-length = #3
  \override Glissando.springs-and-rods = #ly:spanner::set-spacing-rods
  \override Glissando.thickness = #2
  %% the lick starts on beat 3 of bar 40
  r2 \grace g'8\2 \^ a'8\2 \^ g'8\2 f'8\2 d'8\3
  |
  \grace g'8\2 \glissando a'4\2 c''8\1 a'8\2 \grace d''8\1 \^ e''8\1 \^ d''8\1 c''8\1 d''8\1
  |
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
    \new TabStaff \melody
    %% MIDI balance, \midi score only. Default velocity is 90/127.
    \new DrumStaff \with {
      midiMinimumVolume = #0.9
      midiMaximumVolume = #1.0
    } { \songbookDrums \nbbars }
  >>
  \midi {}
}
