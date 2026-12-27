# Bangla <-> Syloti Nagri round trip in the real converter UI.
# The convert API is stubbed with Mock, so the recording is deterministic
# and never depends on the live API. The fixtures return the same
# sentence pair the UI itself lists under "Try an Example":
#   সিলেট একটি সুন্দর শহর  <->  ꠍꠤꠟꠐ ꠄꠇꠔꠣ ꠡꠥꠘ꠆ꠖꠞ ꠡꠞ
# The tape clicks the UI's own "Use Demo Token" button for the dummy
# token the Convert button requires; no real token is involved.
# Record from the repo root:
#   npm ci && npm run build
#   npx rolltape@0.4.0 run demo/demo.tape --serve "npx vite preview --port 4173 --host 127.0.0.1"
Output docs/demo.gif docs/demo.png

Set Viewport 1104x760
Set Fps 12
Set Theme light
Set Locale bn
Set Padding 40
Set WindowFrame browser
Set Cursor smooth
Set AutoZoom false
Set CaptionStyle lower-third
Set MaxGifSize 4MB
Set Background linear-gradient(145deg, #ecfdf5 0%, #fdf2f8 55%, #fff7ed 100%)

Mock POST "**/api/convert/**" 200 fixtures/convert-bangla-to-syloti.json delay=250ms

Goto http://127.0.0.1:4173/
Wait "Start Converting"
Sleep 400ms
Caption "Bangla and Syloti Nagri, in one converter" 1200ms
Click "Start Converting"
Wait "Text Converter"
Click "Use Demo Token"
Click "#input-text"
Caption "Bangla to Syloti Nagri is selected" 1100ms
Type "#input-text" "সিলেট একটি সুন্দর শহর" 65ms
Sleep 400ms
Caption "Type a Bangla sentence" 1200ms
Click "Convert Text"
Wait "ꠍꠤꠟꠐ ꠄꠇꠔꠣ ꠡꠥꠘ꠆ꠖꠞ ꠡꠞ"
Sleep 500ms
Caption "Sylhet, written in Syloti Nagri" 1600ms
Mock POST "**/api/convert/**" 200 fixtures/convert-syloti-to-bangla.json delay=250ms
Click "Syloti Nagri → Bangla"
Click "#input-text"
Caption "Now convert it back to Bangla" 1200ms
Type "#input-text" "ꠍꠤꠟꠐ ꠄꠇꠔꠣ ꠡꠥꠘ꠆ꠖꠞ ꠡꠞ" 45ms
Sleep 400ms
Click "Convert Text"
Wait "সিলেট একটি সুন্দর শহর"
Sleep 500ms
Caption "সিলেট একটি সুন্দর শহর — back in Bangla" 1800ms
Hover "#input-text"
Scroll up 140
Sleep 1200ms
Screenshot
Sleep 400ms
