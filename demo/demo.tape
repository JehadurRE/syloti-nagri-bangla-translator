# Bangla input and Syloti Nagri examples in the real converter UI.
# Record from the repo root:
#   npm ci && npm run build
#   npx rolltape@0.2.1 run demo/demo.tape --serve "npx vite preview --port 4173 --host 127.0.0.1"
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

Goto http://127.0.0.1:4173/
Wait "Start Converting"
Sleep 400ms
Caption "Bangla and Syloti Nagri, in one converter" 1200ms
Click "Start Converting"
Wait "Text Converter"
Sleep 500ms
Caption "Bangla to Syloti Nagri is selected" 1100ms
Click "#input-text"
Type "#input-text" "সিলেট একটি সুন্দর শহর" 65ms
Sleep 400ms
Caption "Type a Bangla sentence" 1400ms
Click "Syloti Nagri → Bangla"
Wait "ꠍꠤꠟꠐ ꠄꠇꠔꠣ ꠡꠥꠘ꠆ꠖꠞ ꠡꠞ"
Sleep 400ms
Caption "Switch scripts to see Syloti Nagri" 1200ms
Click "ꠍꠤꠟꠐ ꠄꠇꠔꠣ ꠡꠥꠘ꠆ꠖꠞ ꠡꠞ"
Hover "#input-text"
Scroll down 140
Sleep 1600ms
Caption "Sylhet, written in Syloti Nagri" 1800ms
Sleep 900ms
Screenshot
Sleep 400ms
