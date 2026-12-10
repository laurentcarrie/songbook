\version "2.24.3"

\include "macros.ly"
\include "predefined-guitar-fretboards.ly"

<<
  \new ChordNames {
    \chordmode {
      d1 e1 fis1 b:m
      gis:dim7 ais:dim d
    }
  }

  \new FretBoards {
    <d\4 a\3 d'\2 fis'\1>1
    <e,\6 b,\5 e\4 gis\3>1
    <fis,\6 cis\5 fis\4 ais\3>1
    <b,\5 fis\4 b\3 d'\2>1
    <gis,\6 f\4 b\3 d'\2>1
    <ais,\5 e\4 ais\3 cis'\2>1
    <a,\5 d\4 a\3 d'\2>

  }

>>
