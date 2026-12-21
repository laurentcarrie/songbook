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

accord_fism =
#(define-music-function (dur) (ly:duration?)
   #{ <fis,\6 cis\5 fis\4 a\3>$dur #})

accord_d =
#(define-music-function (dur) (ly:duration?)
   #{ <a,\5 d\4 a\3 d'\2>$dur #})

accord_bm =
#(define-music-function (dur) (ly:duration?)
   #{ <b,\6 fis\5 b\4 d'\3 b\2 e'\1>$dur #})


mesure_fism = {
  \accord_fism 4
  \deadNote \accord_fism 8
  \deadNote \accord_fism 16
  \deadNote \accord_fism 16
  \accord_fism 4
  \deadNote \accord_fism 8
  \deadNote \accord_fism 16
  \deadNote \accord_fism 16

}

mesure_d = {
  \accord_d 4
  \deadNote \accord_d 8
  \deadNote \accord_d 16
  \deadNote \accord_d 16
  \accord_d 4
  \deadNote \accord_d 8
  \deadNote \accord_d 16
  \deadNote \accord_d 16

}

mesure_bm = {
  \accord_bm 4
  \deadNote \accord_bm 8
  \deadNote \accord_bm 16
  \deadNote \accord_bm 16
  \accord_bm 4
  \deadNote \accord_bm 8
  \deadNote \accord_bm 16
  \deadNote \accord_bm 16

}



harmonies = \chordmode { fis1:m fis1:m d1 d1 b1:m b1:m f1:m f1:m }
songTempo = { \tempo 4 = \songtempo }

rythm = {
  \clef "treble_8"
  \songTempo

  \repeat volta 2 {
    \mesure_fism
    |
    \mesure_fism
    |
    \mesure_d
    |
    \mesure_d
    |
    \mesure_bm
    |
    \mesure_bm
    |
    \mesure_fism
    |
    \mesure_fism
  }
}
