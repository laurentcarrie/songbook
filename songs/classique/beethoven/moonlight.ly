\version "2.24.0"

%% Transcribed from moonlight_sonata.pdf (arr. Robert Tarchara / Tariq Harb).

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

\header {
  title = "Moonlight Sonata, 1st mvt."
  composer = "Ludwig van Beethoven"
  arranger = "Arr. Robert Tarchara / Tariq Harb"
  instrument = "guitar"
  tagline = ##f
}

moonlight = {
  \clef "treble_8"
  \key cis \minor
  \time 4/4
  \tempo "Adagio sostenuto" 4 = \songtempo
  \override TupletNumber.stencil = ##f
  \override TupletBracket.bracket-visibility = ##f
  \tuplet 3/2 { <cis\5 gis\3>8 cis'8\2 e'8\1 } \tuplet 3/2 { gis8\3 cis'8\2 e'8\1 } \tuplet 3/2 { gis8\3 cis'8\2 e'8\1 } \tuplet 3/2 { gis8\3 cis'8\2 e'8\1 } |  %% 1
  \tuplet 3/2 { <b,\5 gis\3>8 cis'8\2 e'8\1 } \tuplet 3/2 { gis8\3 cis'8\2 e'8\1 } \tuplet 3/2 { gis8\3 cis'8\2 e'8\1 } \tuplet 3/2 { gis8\3 cis'8\2 e'8\1 } |  %% 2
  \tuplet 3/2 { <a,\5 a\3>8 cis'8\2 e'8\1 } \tuplet 3/2 { a8\3 cis'8\2 e'8\1 } \tuplet 3/2 { <fis,\6 a\3>8 d'8\2 fis'8\1 } \tuplet 3/2 { a8\3 d'8\2 fis'8\1 } |  %% 3
  \tuplet 3/2 { <gis,\6 gis\4>8 c'8\3 fis'8\2 } \tuplet 3/2 { gis8\4 cis'8\3 e'8\2 } \tuplet 3/2 { <gis,\6 gis\4>8 cis'8\3 dis'8\2 } \tuplet 3/2 { fis8\4 c'8\3 dis'8\2 } |  %% 4
  \tuplet 3/2 { <gis,\6 e\5>8 gis8\4 cis'8\3 } \tuplet 3/2 { gis8\4 cis'8\3 e'8\2 } \tuplet 3/2 { gis8\4 cis'8\3 e'8\2 } \tuplet 3/2 { <gis,\6 gis'\1>8 gis8\4 } e'32*2/3\2 gis'16\1 |  %% 5
  \tuplet 3/2 { <c\6 gis'\2>8 gis8\4 dis'8\3 } \tuplet 3/2 { gis8\4 dis'8\3 fis'8\2 } \tuplet 3/2 { gis8\4 dis'8\3 fis'8\2 } \tuplet 3/2 { <c\6 gis'\2>8 gis8\4 } dis'32*2/3\3 gis'16\2 |  %% 6
  \tuplet 3/2 { <cis\5 gis'\1>8 cis'8\3 e'8\2 } \tuplet 3/2 { gis8\4 cis'8\3 e'8\2 } \tuplet 3/2 { <fis\4 a'\1>8 cis'8\3 fis'8\2 } \tuplet 3/2 { <a\5\harmonic>8 cis'8\3 fis'8\2 } |  %% 7
  \tuplet 3/2 { <b,\6 gis'\1>8 b8\3 e'8\2 } \tuplet 3/2 { gis8\4 b8\3 e'8\2 } \tuplet 3/2 { <b,\5 a\3 fis'\1>8 b8\3 dis'8\2 } \tuplet 3/2 { <a\4 b'\1>8 b8\2 dis'8\3 } |  %% 8
  \tuplet 3/2 { <e,\6 gis\4 e'\1>8 b8\2 e'8\1 } \tuplet 3/2 { gis8\3 b8\2 e'8\1 } \tuplet 3/2 { gis8\3 b8\2 e'8\1 } \tuplet 3/2 { gis8\3 b8\2 e'8\1 } |  %% 9
  \tuplet 3/2 { <e,\6 e\4 g\3>8 b8\2 e'8\1 } \tuplet 3/2 { g8\3 b8\2 e'8\1 } \tuplet 3/2 { g8\3 b8\2 e'8\1 } \tuplet 3/2 { <e\4 g'\1>8 g8\3 <b\2 g'\1>8 } |  %% 10
  \tuplet 3/2 { <d\4 g'\1>8 b8\3 f'8\2 } \tuplet 3/2 { g8\4 b8\3 f'8\2 } \tuplet 3/2 { g8\4 b8\3 f'8\2 } \tuplet 3/2 { <g\4 g'\1>8 b8\3 <f'\2 g'\1>8 } |  %% 11
  \tuplet 3/2 { <c\5 g'\1>8 c'8\3 e'8\2 } \tuplet 3/2 { <b,\5 g\3>8 b8\2 e'8\1 } \tuplet 3/2 { <ais,\5 g\3>8 cis'8\2 e'8\1 } \tuplet 3/2 { <fis\4 fis'\1>8 cis'8\2 e'8\2 } |  %% 12
  \tuplet 3/2 { <b,\5 fis'\1>8 b8\3 d'8\2 } \tuplet 3/2 { fis8\4 b8\3 d'8\2 } \tuplet 3/2 { <e,\6 g'\1>8 g8\3 cis'8\2 } \tuplet 3/2 { <g,\6 e'\1>8 b8\3 cis'8\2 } |  %% 13
  \tuplet 3/2 { <fis,\6 fis'\1>8 b8\3 d'8\2 } \tuplet 3/2 { fis8\4 b8\3 d'8\2 } \tuplet 3/2 { <fis,\6 fis'\1>8 ais8\3 cis'8\2 } \tuplet 3/2 { fis8\4 ais8\3 cis'8\2 } |  %% 14
  \tuplet 3/2 { <b,\5 b\3>8 d'8\2 fis'8\1 } \tuplet 3/2 { b8\3 d'8\2 fis'8\1 } \tuplet 3/2 { b8\3 dis'8\2 fis'8\1 } \tuplet 3/2 { <b\4 b'\1>8 dis'8\3 fis'8\2 } |  %% 15
  \tuplet 3/2 { <b\4 c''\1>8 e'8\3 g'8\2 } \tuplet 3/2 { <e,\6 b\4>8 e'8\3 g'8\2 } \tuplet 3/2 { <g\5 b\4>8 e'8\3 g'8\2 } \tuplet 3/2 { <e,\6 ais'\1>8 e'8\3 g'8\2 } |  %% 16
  \tuplet 3/2 { <b,\6 b'\1>8 dis'8\3 fis'8\2 } \tuplet 3/2 { b8\4 dis'8\3 fis'8\2 } \tuplet 3/2 { b8\4 dis'8\3 fis'8\2 } \tuplet 3/2 { <b\4 b'\1>8 dis'8\3 fis'8\2 } |  %% 17
  \tuplet 3/2 { <b\4 c''\1>8 e'8\3 g'8\2 } \tuplet 3/2 { <e,\6 b\4>8 e'8\3 g'8\2 } \tuplet 3/2 { <g\5 b\4>8 e'8\3 g'8\2 } \tuplet 3/2 { <e,\6 ais'\1>8 e'8\3 g'8\2 } |  %% 18
  \tuplet 3/2 { <b,\6 b'\1>8 dis'8\3 fis'8\2 } \tuplet 3/2 { b8\4 dis'8\3 fis'8\2 } \tuplet 3/2 { <gis\4 b'\1>8 d'8\3 f'8\2 } \tuplet 3/2 { gis8\4 d'8\3 f'8\2 } |  %% 19
  \tuplet 3/2 { <f\5 b'\1>8 cis'8\3 gis'8\2 } \tuplet 3/2 { b8\4 cis'8\3 gis'8\2 } \tuplet 3/2 { <fis\4 a'\1>8 cis'8\3 fis'8\2 } \tuplet 3/2 { <a\5\harmonic>8 cis'8\3 fis'8\2 } |  %% 20
  \tuplet 3/2 { <b,\5 g'\1>8 b8\2 d'8\2 } \tuplet 3/2 { g8\3 b8\2 d'8\2 } \tuplet 3/2 { <c\5 fis'\1>8 a8\3 dis'8\2 } \tuplet 3/2 { fis8\4 a8\3 dis'8\2 } |  %% 21
  \tuplet 3/2 { <cis\5 cis'\2>8 fis8\4 a8\3 } \tuplet 3/2 { cis8\5 fis8\4 a8\3 } \tuplet 3/2 { <cis\5 cis'\3>8 fis8\4 gis8\4 } \tuplet 3/2 { cis8\5 f8\5 gis8\4 } |  %% 22
  \tuplet 3/2 { <fis,\6 fis\4>8 a8\3 cis'8\2 } \tuplet 3/2 { a8\3 cis'8\2 fis'8\1 } \tuplet 3/2 { cis'8\4 fis'8\3 a'8\2 } \tuplet 3/2 { <cis'\4 cis''\1>8 fis'8\3 } a'32*2/3\2 cis''16\1 |  %% 23
  \tuplet 3/2 { <cis\6 cis''\1>8 f'8\3 b'8\2 } \tuplet 3/2 { cis'8\4 f'8\3 b'8\2 } \tuplet 3/2 { cis'8\4 f'8\3 b'8\2 } \tuplet 3/2 { <cis'\4 cis''\1>8 f'8\3 } b'32*2/3\2 cis''16\1 |  %% 24
  \tuplet 3/2 { <fis\5 cis''\1>8 fis'8\3 a'8\2 } \tuplet 3/2 { cis'8\4 fis'8\3 a'8\2 } \tuplet 3/2 { <dis\5 c''\1>8 fis'8\2 a'8\2 } \tuplet 3/2 { <cis\6 cis''\1>8 fis'8\3 a'8\2 } |  %% 25
  \tuplet 3/2 { <gis\5 dis''\1>8 fis'8\3 gis'8\2 } \tuplet 3/2 { c'8\4 fis'8\3 gis'8\2 } \tuplet 3/2 { c'8\4 fis'8\3 gis'8\2 } \tuplet 3/2 { <gis\5 dis''\1>8 fis'8\3 gis'8\2 } |  %% 26
  \tuplet 3/2 { <cis\6 e''\1>8 e'8\3 gis'8\2 } \tuplet 3/2 { cis'8\4 e'8\3 gis'8\2 } \tuplet 3/2 { <fis\5 dis''\1>8 fis'8\3 a'8\2 } \tuplet 3/2 { <g\5 cis''\1>8 e'8\3 ais'8\2 } |  %% 27
  \tuplet 3/2 { <gis,\6 c''\1>8 c'8\3 dis'8\2 } \tuplet 3/2 { gis'8\1 c'8\3 dis'8\2 } \tuplet 3/2 { a'8\1 c'8\3 dis'8\2 } \tuplet 3/2 { fis'8\2 gis8\4 c'8\3 } |  %% 28
  \tuplet 3/2 { gis,8\6 c'8\3 dis'8\2 } \tuplet 3/2 { gis8\4 c'8\3 dis'8\2 } \tuplet 3/2 { a8\4 c'8\3 dis'8\2 } \tuplet 3/2 { fis8\4 c'8\3 dis'8\2 } |  %% 29
  \tuplet 3/2 { <e,\6 gis\5>8 e'8\3 gis'8\2 } \tuplet 3/2 { cis''8\1 e'8\3 gis'8\2 } \tuplet 3/2 { e''8\1 e'8\3 gis'8\2 } \tuplet 3/2 { cis''8\1 e'8\3 gis'8\2 } |  %% 30
  \tuplet 3/2 { gis,8\6 e8\4 gis8\3 } \tuplet 3/2 { cis'8\2 e8\4 gis8\3 } \tuplet 3/2 { e'8\1 e8\4 gis8\3 } \tuplet 3/2 { cis'8\2 e8\4 gis8\3 } |  %% 31
  \tuplet 3/2 { <gis,\6 dis\5>8 a8\4 fis8\4 } \tuplet 3/2 { c'8\3 a8\4 dis'8\2 } \tuplet 3/2 { c'8\3 fis'8\2 dis'8\3 } \tuplet 3/2 { a'8\1 fis'8\2 c''8\1 } |  %% 32
  \tuplet 3/2 { <gis,\6 e\5>8 cis'8\3 gis8\4 } \tuplet 3/2 { e'8\1 cis'8\3 gis'8\2 } \tuplet 3/2 { e'8\3 cis''8\1 gis'8\2 } \tuplet 3/2 { e''8\1 cis''8\1 gis'8\2 } |  %% 33
  \tuplet 3/2 { <gis,\6 cis\5>8 g8\3 e8\4 } \tuplet 3/2 { ais8\3 g8\4 cis'8\2 } \tuplet 3/2 { ais8\3 e'8\1 cis'8\3 } \tuplet 3/2 { g'8\1 e'8\2 ais'8\1 } |  %% 34
  \tuplet 3/2 { <gis,\6 fis\4>8 c'8\3 a8\4 } \tuplet 3/2 { dis'8\2 c'8\3 fis'8\2 } \tuplet 3/2 { dis'8\2 a'8\1 fis'8\2 } \tuplet 3/2 { c''8\1 a'8\2 dis''8\1 } |  %% 35
  \tuplet 3/2 { c''8\1 fis'8\3 a'8\2 } \tuplet 3/2 { dis'8\3 fis'8\2 c'8\3 } \tuplet 3/2 { dis'8\2 a8\3 c'8\2 } \tuplet 3/2 { fis8\4 a8\3 dis8\4 } |  %% 36
  \tuplet 3/2 { fis8\4 c8\5 dis8\4 } \tuplet 3/2 { a,8\5 c8\5 fis,8\6 } \tuplet 3/2 { a,8\5 dis8\5 fis8\4 } \tuplet 3/2 { cis8\5 fis8\4 a8\3 } |  %% 37
  \tuplet 3/2 { c8\5 fis8\4 gis8\3 } \tuplet 3/2 { a8\3 gis8\4 fis8\4 } \tuplet 3/2 { dis8\5 fis8\4 a8\3 } \tuplet 3/2 { cis8\5 fis8\4 a8\3 } |  %% 38
  \tuplet 3/2 { c8\5 fis8\4 gis8\3 } \tuplet 3/2 { a8\3 gis8\4 fis8\4 } \tuplet 3/2 { d8\5 fis8\4 a8\3 } \tuplet 3/2 { cis8\5 fis8\4 a8\3 } |  %% 39
  \tuplet 3/2 { c8\5 fis8\4 gis8\3 } \tuplet 3/2 { a8\3 gis8\4 fis8\4 } \tuplet 3/2 { <a,\6 cis\5>8 e8\4 cis'8\2 } \tuplet 3/2 { cis8\5 e8\4 cis'8\2 } |  %% 40
  \tuplet 3/2 { dis8\5 a8\4 cis'8\3 } \tuplet 3/2 { dis8\5 a8\4 cis'8\3 } \tuplet 3/2 { <gis,\6 dis\5>8 gis8\4 c'8\3 } \tuplet 3/2 { dis8\5 fis8\4 c'8\3 } |  %% 41
  \tuplet 3/2 { <gis,\6 e\5>8 gis8\4 cis'8\3 } \tuplet 3/2 { gis8\4 cis'8\3 e'8\2 } \tuplet 3/2 { gis8\4 cis'8\3 e'8\2 } \tuplet 3/2 { <gis,\6 gis'\1>8 gis8\4 } e'32*2/3\2 gis'16\1 |  %% 42
  \tuplet 3/2 { <c\6 gis'\2>8 gis8\4 dis'8\3 } \tuplet 3/2 { gis8\4 dis'8\3 fis'8\2 } \tuplet 3/2 { gis8\4 dis'8\3 fis'8\2 } \tuplet 3/2 { <c\6 gis'\2>8 gis8\4 } dis'32*2/3\3 gis'16\2 |  %% 43
  \tuplet 3/2 { <cis\5 gis'\1>8 cis'8\3 e'8\2 } \tuplet 3/2 { gis8\4 cis'8\3 e'8\2 } \tuplet 3/2 { <fis\4 a'\1>8 cis'8\3 fis'8\2 } \tuplet 3/2 { <a\5\harmonic>8 cis'8\3 fis'8\2 } |  %% 44
  \tuplet 3/2 { <b,\6 gis'\1>8 b8\3 e'8\2 } \tuplet 3/2 { gis8\4 b8\3 e'8\2 } \tuplet 3/2 { <b,\5 a\3 fis'\1>8 b8\3 dis'8\2 } \tuplet 3/2 { <a\4 b'\1>8 b8\2 dis'8\3 } |  %% 45
  \tuplet 3/2 { <e,\6 gis\4 e'\1>8 b8\2 e'8\1 } \tuplet 3/2 { b8\2 e'8\1 gis'8\2 } \tuplet 3/2 { b8\4 e'8\3 gis'8\2 } \tuplet 3/2 { <b\4 b'\1>8 e'8\3 } gis'32*2/3\2 b'16\1 |  %% 46
  \tuplet 3/2 { <b,\6 b'\1>8 dis'8\3 a'8\2 } \tuplet 3/2 { b8\4 dis'8\3 a'8\2 } \tuplet 3/2 { b8\4 dis'8\3 a'8\2 } \tuplet 3/2 { <b\4 b'\1>8 dis'8\3 } a'32*2/3\2 b'16\1 |  %% 47
  \tuplet 3/2 { <e,\6 b'\1>8 e'8\3 gis'8\2 } \tuplet 3/2 { b8\4 e'8\3 gis'8\2 } \tuplet 3/2 { <dis\5 c''\1>8 fis'8\2 gis'8\2 } \tuplet 3/2 { <cis\6 cis''\1>8 e'8\3 gis'8\2 } |  %% 48
  \tuplet 3/2 { <gis\5 dis''\1>8 fis'8\3 gis'8\2 } \tuplet 3/2 { c'8\4 fis'8\3 gis'8\2 } \tuplet 3/2 { <cis\6 e''\1>8 e'8\3 gis'8\2 } \tuplet 3/2 { cis'8\4 e'8\3 gis'8\2 } |  %% 49
  \tuplet 3/2 { <fis\5 d''\1>8 fis'8\3 a'8\2 } \tuplet 3/2 { <d'\4\harmonic>8 fis'8\3 a'8\2 } \tuplet 3/2 { <gis\5 c''\1>8 fis'8\3 gis'8\2 } \tuplet 3/2 { c'8\4 fis'8\3 gis'8\2 } |  %% 50
  \tuplet 3/2 { <cis\6 cis''\1>8 e'8\3 gis'8\2 } \tuplet 3/2 { cis'8\4 e'8\3 gis'8\2 } \tuplet 3/2 { cis'8\4 f'8\3 gis'8\2 } \tuplet 3/2 { <cis'\4 cis''\1>8 f'8\3 gis'8\2 } |  %% 51
  \tuplet 3/2 { <cis\6 d''\1>8 fis'8\3 a'8\2 } \tuplet 3/2 { fis8\5 fis'8\3 a'8\2 } \tuplet 3/2 { <a\5\harmonic>8 fis'8\3 a'8\2 } \tuplet 3/2 { <fis\5 c''\1>8 fis'8\3 a'8\2 } |  %% 52
  \tuplet 3/2 { <cis\6 cis''\1>8 f'8\3 gis'8\2 } \tuplet 3/2 { cis'8\4 f'8\3 gis'8\2 } \tuplet 3/2 { cis'8\4 f'8\3 gis'8\2 } \tuplet 3/2 { <cis'\4 cis''\1>8 f'8\3 gis'8\2 } |  %% 53
  \tuplet 3/2 { <cis\6 d''\1>8 fis'8\3 a'8\2 } \tuplet 3/2 { fis8\5 fis'8\3 a'8\2 } \tuplet 3/2 { <a\5\harmonic>8 fis'8\3 a'8\2 } \tuplet 3/2 { <fis\5 c''\1>8 fis'8\3 a'8\2 } |  %% 54
  \tuplet 3/2 { <cis\6 cis''\1>8 f'8\3 gis'8\2 } \tuplet 3/2 { cis'8\4 f'8\3 gis'8\2 } \tuplet 3/2 { <fis\5 cis''\1>8 fis'8\3 a'8\2 } \tuplet 3/2 { cis'8\4 fis'8\3 a'8\2 } |  %% 55
  \tuplet 3/2 { <b,\6 b'\1>8 dis'8\3 a'8\2 } \tuplet 3/2 { b8\4 dis'8\3 a'8\2 } \tuplet 3/2 { b8\4 dis'8\3 a'8\2 } \tuplet 3/2 { <e,\6 b'\1>8 e'8\3 gis'8\2 } |  %% 56
  \tuplet 3/2 { <cis\5 a'\1>8 e'8\2 gis'8\1 } \tuplet 3/2 { <dis\5 a'\1>8 dis'8\3 fis'8\2 } \tuplet 3/2 { <c\5 gis'\1>8 dis'8\2 fis'8\1 } \tuplet 3/2 { <cis\5 gis'\1>8 cis'8\3 e'8\2 } |  %% 57
  \tuplet 3/2 { <a,\5 fis'\1>8 cis'8\3 dis'8\2 } \tuplet 3/2 { a8\3 cis'8\3 dis'8\2 } \tuplet 3/2 { <gis\4 gis'\1>8 cis'8\3 dis'8\2 } \tuplet 3/2 { <fis\4 a'\1>8 cis'8\3 dis'8\2 } |  %% 58
  \tuplet 3/2 { <gis,\6 gis'\1>8 cis'8\3 e'8\2 } \tuplet 3/2 { gis8\4 cis'8\3 e'8\2 } \tuplet 3/2 { <gis,\6 gis'\1>8 c'8\3 dis'8\2 } \tuplet 3/2 { fis8\4 c'8\3 dis'8\2 } |  %% 59
  \tuplet 3/2 { <gis,\6 cis'\3>8 gis8\4 cis'8\3 } \tuplet 3/2 { gis8\4 cis'8\3 e'8\2 } \tuplet 3/2 { gis8\4 cis'8\3 e'8\2 } \tuplet 3/2 { <gis,\6 gis\4>8 cis'8\3 <gis,\6 e'\2>8 } |  %% 60
  \tuplet 3/2 { <gis,\6 gis\4>8 c'8\3 fis'8\2 } \tuplet 3/2 { gis8\4 c'8\3 fis'8\2 } \tuplet 3/2 { gis8\4 c'8\3 fis'8\2 } \tuplet 3/2 { <gis,\6 gis\4>8 c'8\3 <gis,\6 fis'\2>8 } |  %% 61
  \tuplet 3/2 { <gis,\6 gis\4>8 e'8\2 cis'8\3 } \tuplet 3/2 { gis'8\1 e'8\2 cis''8\1 } \tuplet 3/2 { gis'8\2 e''8\1 cis''8\2 } \tuplet 3/2 { <gis\5 gis''\1>8 e''8\1 <gis\5 cis''\1>8 } |  %% 62
  \tuplet 3/2 { <gis\5 c''\1>8 dis''8\1 a'8\2 } \tuplet 3/2 { c''8\1 fis'8\2 a'8\1 } \tuplet 3/2 { dis'8\2 fis'8\1 a8\3 } \tuplet 3/2 { <gis,\6 c'\3>8 gis8\4 <gis,\6 fis\4>8 } |  %% 63
  \tuplet 3/2 { <gis,\6 cis'\3>8 e'8\2 cis'8\3 } \tuplet 3/2 { gis'8\1 e'8\2 cis''8\1 } \tuplet 3/2 { gis'8\2 e''8\1 cis''8\2 } \tuplet 3/2 { <gis\5 gis''\1>8 e''8\1 <gis\5 cis''\1>8 } |  %% 64
  \tuplet 3/2 { <gis\5 c''\1>8 dis''8\1 a'8\2 } \tuplet 3/2 { c''8\1 fis'8\2 a'8\1 } \tuplet 3/2 { dis'8\2 fis'8\1 a8\3 } \tuplet 3/2 { <gis,\6 c'\3>8 gis8\4 <gis,\6 fis\4>8 } |  %% 65
  \tuplet 3/2 { <cis\6 cis'\4>8 gis'8\2 cis''8\1 } \tuplet 3/2 { e''8\1 cis''8\1 gis'8\2 } \tuplet 3/2 { cis'8\4 e'8\3 gis'8\2 } \tuplet 3/2 { cis''8\1 gis'8\2 e'8\1 } |  %% 66
  \tuplet 3/2 { <cis\5 gis\4>8 cis'8\3 e'8\2 } \tuplet 3/2 { gis'8\1 e'8\2 cis'8\3 } \tuplet 3/2 { gis8\4 cis'8\3 gis8\4 } \tuplet 3/2 { e8\5 gis8\4 e8\5 } |  %% 67
  cis2\5 <cis\6 e\5 gis\4 cis'\3>2 |  %% 68
  <cis\6 e\5 gis\4 cis'\3>1\fermata |  %% 69
  \bar "|."
}

\score {
  \new TabStaff { \tabFullNotation \moonlight }
  \layout {}
}

\score {
  \unfoldRepeats \new Staff \moonlight
  \midi {}
}
