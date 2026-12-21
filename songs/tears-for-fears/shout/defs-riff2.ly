\version "2.24.0"

%% Corpus-wide library: articulation marks, songbookBeatMarks. A real file
%% under songs/, mirrored into the sandbox, so this include resolves both when
%% the build compiles the sandbox copy and when the editor compiles the source.
\include "../../songbook.ily"

%% macros.ly carries only `songtempo = <song.yml info.tempo>`, the one value
%% that differs per song. band-songbook generates it next to the .ly, so it is
%% there during a build but NOT when this file is compiled straight from songs/
%% in the editor - and a missing \include is a hard error. Hence the guard:
%% \include cannot go inside an if, but ly:parser-include-string can.
%%
%% The fallback is editor-only. A build always finds macros.ly and therefore
%% always uses the real tempo from song.yml; the editor reads the same tempo
%% straight from song.yml (100 only if it cannot be read).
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

%% Shared definitions for riff1.ly and riff1-rythmique.ly.
%% Definitions ONLY - no \header and no \score. A file with a \score cannot be
%% included: its scores would be emitted again in the including file, adding
%% pages to the PDF and a second <name>-1.midi that the build does not expect.
%% Bold glissando. Thickness only - the line keeps its natural length, so
%% between adjacent frets it stays short.
boldGlissando = {
  \override Glissando.thickness = #5
}

%% Show note durations in the tablature. A TabStaff hides stems, flags, beams
%% and dots by default; this is the rhythm-related subset of \tabFullNotation,
%% without the time signature, dynamics and tuplet brackets it also restores.
tabDurations = {
  \revert TabStaff.Stem.length
  \revert TabStaff.Stem.no-stem-extend
  \revert TabStaff.Stem.details
  \revert TabStaff.Stem.stencil
  \revert TabStaff.Flag.style
  \revert TabStaff.Flag.stencil
  \override TabStaff.Stem.stencil = #tabvoice::draw-double-stem-for-half-notes
  \override TabStaff.Stem.X-extent = #tabvoice::make-double-stem-width-for-half-notes
  \revert TabStaff.NoteColumn.ignore-collision
  \set TabStaff.autoBeaming = ##t
  \revert TabStaff.Beam.stencil
  \revert TabStaff.Dots.stencil
  \revert TabStaff.Tie.stencil
  \revert TabStaff.Tie.after-line-breaking
  %% A TabStaff also hides rests (engraver-init.ly sets Rest.stencil = ##f),
  %% so an r8 would simply be invisible.
  \revert TabStaff.Rest.stencil
  \revert TabStaff.MultiMeasureRest.stencil
  \revert TabStaff.MultiMeasureRestNumber.stencil
  \revert TabStaff.MultiMeasureRestText.stencil
}

accord_a =
#(define-music-function (dur) (ly:duration?)
   #{ <a,\5 e\4 a\3 cis'\2>$dur #})

accord_b =
#(define-music-function (dur) (ly:duration?)
   #{ <b,\5 fis\4 b\3 dis'\2>$dur #})



mesure_a = {
  \accord_a 4
  \accord_a 4
  \accord_a 4
  \accord_a 4
}

mesure_b = {
  \accord_b 4
  \accord_b 4
  \accord_b 4
  \accord_b 4
}


harmonies = \chordmode { a1 a1 b1 b1 b1 }
songTempo = { \tempo 4 = \songtempo }

rythm = {
  \clef "treble_8"
  \songTempo

  \repeat volta 2 {
    \mesure_a
    |
    \mesure_a
    |
    \mesure_b
    |
    \mesure_b
  }
}
