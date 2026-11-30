# 썸네일 뽑기 앱 제작 프롬프트 (v2, 2026-11-30)

> 이 문서를 그대로 주면 같은 앱을 처음부터 만들 수 있다. 바꾸고 싶은 부분은 [입력]에 적는다.

## [입력]
- 채널명·라벨: nodnod club / SEOUL GROOVE / CAFE MOOD (썸네일 오른쪽 위 라벨)
- 큰 글씨: PLAYLIST
- 캐릭터: 서울에 사는 20대 중반 한국 여성 (실존 인물과 닮지 않게)
- 화풍: 아래 '이미지 프롬프트 틀' 그대로
- 바꿀 것 / 더할 것: (자유)

---

## 1. 앱이 하는 일
유튜브 플레이리스트 썸네일용 이미지 프롬프트를 만든다. **얼굴과 화풍은 고정**하고 머리·자세·표정·옷·액세서리·소품·배경 7칸을 버튼 한 번에 새로 뽑는다. 결과 프롬프트를 복사해 이미지 생성 도구에 붙여 넣는다(얼굴 고정은 참조 이미지 첨부로). 뽑힌 조합은 간단한 캔버스 그림으로 미리 보여 준다.

## 2. 화면 구성 (가족앱 '우리집 보드'와 같은 디자인 시스템)
- 모바일 우선 한 열, 최대 폭 480px, 좌우 여백 16px(안전 영역 포함). 하단 여백 210px
- 평면 디자인, 테두리 없음. 흰 바탕 기본, 해·달 버튼으로 다크 전환(브라우저 저장)
- 색 토큰: stage #ffffff / card #f4f4f2 / surface #ebebe8 / surface-2 #e1e1dd / text #111 / muted #77776f / green #3cc36e(다크 #66cf86) / inverse #111(다크 #fff) / object(섬) #111
  - 다크: stage #0c0c0c / card #181818 / surface #232323 / surface-2 #2c2c2c
- 글꼴: Inter(+ Apple SD Gothic Neo). 미리보기용 Anton(PLAYLIST), Noto Serif(라벨 아랫줄)
- **상단 섬**: 검은 알약(높이 36px), 초록 점 + 상태 문구 + 초록 숫자("새 조합 #12 · 2칸 고정"), 바뀔 때 살짝 튐
- **하단 탭바**: 떠 있는 회색 알약, 뽑기·기록·가이드 아이콘. 선택 탭은 검은 알약으로 펼쳐지며 이름 표시
- 카드 둥근 24px, 체크박스 26px(체크 시 초록), 기본 버튼 검정(54px, 둥근 16px), 보조 버튼 surface-2, 토스트 검은 알약

## 3. 탭별 기능
### 뽑기
1. 제목 "썸네일 뽑기" + 해·달 버튼, 한 줄 설명
2. **미리보기 캔버스**(1280×720, 16:9, 둥근 20px): 배경색·질감, 단순화한 인물(머리 색·길이·앞머리·묶음/모자, 옷 색, 헤드폰 색·착용 위치, 눈·볼·입), 소품 자리, "PLAYLIST"와 오른쪽 위 라벨. 그 아래 "구성 미리보기예요…" 안내 한 줄
3. 배경 견본 카드: 색 칩 + "배경 · 색 이름" + 질감
4. 7칸 목록: "이름 · N가지" 라벨, 뽑힌 문장, 오른쪽 "고정" 체크박스. 새로 뽑힌 칸은 살짝 내려오는 애니메이션
5. **버튼 두 개는 화면 아래 탭바 바로 위에 고정**(문장 길이와 상관없이 위치 불변): [원본 룩] [새 조합 뽑기], 뒤로 바탕색 그라데이션
6. 프롬프트 카드: [복사] + 회색 코드 박스
### 기록
- 최근 12개 조합(배경색 칩, "#번호 · 옷 색+종류", "머리 컷 · 소품"), 누르면 복원 후 뽑기 탭으로
### 가이드
- 얼굴 고정 블록 + [복사]
- 얼굴 고정 4단계: ①가장 마음에 드는 얼굴 고르기 ②매번 참조 이미지로 첨부(프롬프트에 '얼굴만 따르기' 규칙 포함) ③배경색이 따라오면 얼굴만 잘라서 참조 ④수십 장이면 캐릭터 학습(5~20장)
- 항상 고정되는 요소 안내

## 4. 뽑기 로직
- 7칸은 각각 여러 **부품의 조합**(부록). 칸별 가짓수 = 부품 수의 곱
- **부품마다 셔플 백**: 섞은 큐에서 하나씩 꺼내고, 비면 현재 값을 뺀 나머지로 다시 섞음 → 누를 때마다 모든 부품이 직전과 다르고, 한 바퀴 돌기 전엔 같은 값이 안 나옴
- 고정된 칸은 건드리지 않음
- 충돌 규칙: 짧은 컷(short bob / short pixie / chin-length bob)에는 묶는 연출이 오지 않게 다시 뽑음
- 현실성을 위한 후보 원칙: 시선은 항상 두 눈 정면, 소품은 항상 손에 쥔 표현, 헤드폰은 '두 귀를 덮고 헤드밴드는 머리 위' 또는 '목에 걸침'만, 과장 표정 없음
- **원본 룩** = 모든 부품의 0번째 값
- 처음 열면 랜덤 시작. 상태(뽑힌 값·고정·기록·셔플 큐·횟수)는 localStorage(try/catch)
- 칸 문장 틀
  - 머리 `{{색}} {{컷}} hair with {{앞머리}}, {{연출}}` / 자세 `{{자세}}, {{카메라}}, {{시선}}` / 표정 `{{강도}} expression: {{분위기}}, {{디테일}}`
  - 옷 `{{핏}} {{색}} {{종류}}` / 액세서리 `{{귀걸이}}, {{헤드폰}} {{착용법}}, {{추가}}`(추가가 nothing else면 생략) / 소품 `{{물건}}, {{드는 방식}}` / 배경 `{{질감}} in a {{색}} tone`
- 배경·옷 색마다 미리보기용 HEX를 함께 둔다

## 5. 이미지 프롬프트 틀 (영어, {{칸}}만 바뀜)
```
YouTube playlist thumbnail, 16:9, 2K.
Japanese anime key-visual illustration style, like a modern lo-fi hip hop anime cover: thin expressive ink lines with varied line weight, loose messy hair strands flying, light pen hatching in the shadows, soft flat cel shading, slightly desaturated pastel colors, large sharp glossy anime eyes with strong highlights, small nose. Overall attitude: cool and slightly sulky, effortlessly chic.

FIXED FACE (identical in every image; if a reference image is attached, copy its face, eye shape and proportions exactly): the same original Korean woman in her mid-20s in Seoul, 2026, not resembling any real person. Large sharp glossy anime eyes with strong highlights and dark irises, small nose, small lips, soft blush on the cheeks, the same face shape and features in every image.
REFERENCE RULE: use the attached reference image ONLY for the face. Do NOT copy its background color, hairstyle, outfit, accessories, props, pose or text layout; follow the descriptions below for all of those.

Extreme close-up composition: the face and shoulders fill most of the frame and are cropped at the edges. Pose: {{자세}}.
Expression: {{표정}}.
Hair: {{머리}}.
Outfit: {{옷}}.
Accessories: {{액세서리}}.
Prop: {{소품}}.
Setting: Seoul, 2026 mood, but no scenery is shown.

REALISM RULES: both eyes symmetrical and aligned, both pupils looking in the same direction (no cross-eye, no wall-eye, no lazy eye). Correct hand anatomy with five fingers. The prop is clearly held by her visible hand; nothing floats or sticks to her face. Headphones are worn correctly: ear cups over the ears and the headband over the head, or resting around the neck; never tucked behind the ears. Only one prop. Realistic object scale.

Background: {{배경}} (this background color overrides any color in the reference image), no scenery, no frame, no border.

Text:
- "PLAYLIST" in large condensed blocky white stencil-style letters with NO outline, laid directly over the lower part of the image, slightly overlapping the character.
- In the top-right corner, fully inside the frame with a clear margin from the top and right edges, a small neat label block in white: the channel name "nodnod club" in bold lowercase sans-serif on the first line, and below it two small white serif lines: "SEOUL GROOVE" / "CAFE MOOD".
No other text. Never write color names or color codes as text.
Not photorealistic, no 3D, not western comic style, not chibi, no real brand logos, not a copy of any existing character.
```

## 6. 배포 형태
1. **claude.ai 아티팩트**: 한 파일 HTML로 발행, 사이드바에 핀 고정
2. **폰·PC 설치형 앱(PWA)**: 같은 HTML + manifest(name "nodnod club 썸네일 뽑기", short_name "썸네일 뽑기", standalone, theme #111, 아이콘 192/512/maskable) + sw.js(네트워크 우선·실패 시 캐시, 버전 올릴 때 캐시 이름 변경) + apple-touch-icon. GitHub Pages(main 브랜치 `roller/`). 아이콘: 검은 둥근 사각형 안 흰 주사위, 가운데 점만 초록
3. **맥 메뉴 막대 앱**: Swift 한 파일(NSStatusItem + NSPopover 안 WKWebView 400×720로 PWA 주소). 왼쪽 클릭 열기/닫기, 오른쪽 클릭 새로고침·브라우저로 열기·종료, Dock 아이콘 없음(LSUIElement). 설치 스크립트가 swiftc로 `~/Applications/ThumbRoller.app` 생성·실행·로그인 항목 등록. 제거 스크립트 포함

## 7. 검수
- 버튼 연속 클릭 시 '새 조합 뽑기' 위치 불변
- 200회 뽑기에서 모든 부품이 매번 직전과 다른지, 짧은 컷+묶음 충돌 0
- 프롬프트에 REALISM RULES와 라벨 여백 문장 포함
- 콘솔 오류 없음, 390px 폭 가로 스크롤 없음, 라이트·다크 둘 다 읽힘
- 복사 실패 시 전체 선택으로 대체

## 부록: 부품 목록 (각 목록의 첫 값이 원본 룩)
- **머리** (6,720가지): color 6개 = [black | jet black | dark brown | ash brown | soft black-brown | deep chestnut]; cut 10개 = [shoulder-length | long straight | short bob | shaggy wolf-cut | short pixie | hime-cut | chin-length bob | long wavy | layered mid-length | long half-curled]; bangs 8개 = [see-through bangs | blunt bangs | curtain bangs | micro bangs | side-swept bangs | a middle part with no bangs | wispy bangs | long face-framing strands]; style 14개 = [loose messy strands flying | loose, tucked behind one ear | loose and wind-tossed | small hair clips on the bangs | a low messy ponytail | a half-up bun | two low braids | a claw clip at the back | two small space buns | a messy high bun | a sleek low ponytail | one side braided | under a loose knit beanie | under a bucket hat]
- **자세·구도** (480가지): base 20개 = [head tilted, leaning slightly toward the viewer | chin resting on one hand | shoulders slightly turned, face toward the camera | cheek resting on folded arms as if on a desk | one hand adjusting her headphones | one hand resting near her collarbone | face turned slightly to one side, both eyes still facing the camera | temple leaning against a hand, hair over her fingers | tucking a strand of hair behind her ear | lying on her side, face on a pillow | head resting back against a wall | both hands cupping her cheeks | fingertips lightly touching her headphones | chin tucked into her collar | slight tilt of the head toward the camera | a lazy half-wave near her face | leaning forward on crossed arms, very close | head resting heavily on one shoulder | elbow on a table, hand near her jaw | both hands holding the headphone band]; camera 6개 = [eye-level close-up | slightly low camera angle | slightly high camera angle | gentle dutch tilt | extreme close-up cropped at the forehead | tight crop from the shoulders up]; gaze 4개 = [looking straight into the camera with both eyes | both eyes looking straight at the camera from under the bangs | calm direct eye contact with the camera | eyes lifted slightly, both looking straight at the camera]
- **표정** (576가지): mood 24개 = [cool, slightly sulky | sleepy and unbothered | a tiny one-sided smirk | a blank calm stare | a slight annoyed pout | a soft quiet smile | skeptical, one eyebrow raised | just-woke-up haze | biting her lower lip, thinking | puffed cheek, playfully grumpy | mildly surprised, eyes a bit wider | lost in the music | a knowing faint smile | tired but content | teasing, tongue tip just showing | holding back a laugh | dreamy and distant | deadpan, totally unimpressed | gently frowning, concentrating | shy, glancing with a soft blush | quietly confident | mischievous | melancholic but calm | bored, chin heavy]; detail 8개 = [a faint blush on the cheeks | a few strands falling across her face | glossy eyes catching the light | lips slightly parted | relaxed brows | slightly squinting | eyes a little puffy from sleep | one corner of the mouth lifted]; intensity 3개 = [subtle | clear | natural]
- **옷** (5,760가지): fit 8개 = [oversized | loose | cozy | slightly worn-in | crisp | boxy | relaxed | layered]; color 24개 = [pale blue | cream | charcoal | olive | navy | mustard | sage | dusty pink | lavender | rust | oatmeal | black | white | heather grey | forest green | burgundy | baby blue | camel | mint | denim blue | butter yellow | coral | plum | chocolate brown]; item 30개 = [sweatshirt | cable-knit sweater | hoodie with the hood down | denim jacket over a plain tee | bomber jacket over a plain tee | striped button-up shirt | track jacket zipped halfway | cardigan over a turtleneck | fleece zip-up | flannel shirt over a tank top | leather jacket over a hoodie | dress shirt with rolled sleeves | knit vest over a collared shirt | corduroy jacket | mohair cardigan | plain tee with no text | loosely worn blazer | puffer jacket with the collar up | ribbed off-shoulder knit top | chunky turtleneck sweater | varsity jacket with plain patches and no letters | quilted vest over a long-sleeve tee | raincoat with the hood down | pajama shirt with piping | sweater vest over a white tee | zip-up knit polo | windbreaker | coach jacket | waffle-knit henley | shearling-collar jacket]
- **액세서리·헤드폰** (12,288가지): ear 16개 = [small silver earrings | tiny gold hoops | a silver ear cuff | pearl studs | star-shaped studs | heart-shaped studs | a single long drop earring | multiple small piercings | small silver hoops | tiny crystal studs | a thin chain earring | no earrings | mismatched earrings | small geometric studs | matte black studs | a tiny moon charm earring]; phones 16개 = [big white over-ear headphones | retro silver on-ear headphones | black over-ear headphones | white wired over-ear headphones | cream over-ear headphones | pastel pink over-ear headphones | mint over-ear headphones | retro orange-foam headphones | navy over-ear headphones | matte black wireless headphones | lilac over-ear headphones | grey over-ear headphones | sage green headphones | baby blue headphones | black wired on-ear headphones | clear-frame retro headphones]; wear 4개 = [worn properly over both ears with the headband on top of her head | resting around her neck | worn properly over both ears with the headband over her hair | resting around her neck with the cable hanging naturally]; extra 12개 = [nothing else | round thin-frame glasses | a thin silver chain necklace | a black choker | layered silver rings | a tiny star sticker on the cheek | a scrunchie on the wrist | a beaded bracelet | oversized square glasses | a silver watch | a ribbon in the hair | a small adhesive bandage on the cheek]
- **소품** (288가지): item 48개 = [a steaming coffee mug | an iced coffee cup with a straw | a paper cup of hot tea | a vinyl record | a cassette tape | a small film camera | an open paperback book | a cold canned soda | a half-peeled tangerine | a strawberry milk carton with a straw | a bubble tea with a wide straw | a fountain pen | a folded paper airplane | a blank polaroid photo | a croissant in a paper bag | a ceramic cup of matcha latte | a pair of drumsticks | a retro portable CD player | a red apple with one bite taken | a small knitted plush keychain | a stack of blank record sleeves | a small handheld fan | a mini potted plant | a glass of iced lemon tea | a donut on a napkin | a pair of sunglasses | a rolled-up comic book with no readable text | a tiny cactus in a pot | a disposable camera | a slice of strawberry cake on a fork | a bag of chips | an umbrella handle | a teddy bear keyring | a cup of hot chocolate with marshmallows | a melting ice cream cone | a smartphone with a dark screen | a game controller | a sketchbook and pencil | a bundle of dried flowers | an unlit candle jar | an onigiri wrapped in seaweed | a mandarin-orange soda bottle | a small glass jar of candy | a headphone cable wrapped around her fingers | a takeaway noodle cup with chopsticks | a lollipop | a hot-pack hand warmer | a vinyl record sleeve with a plain cover]; hold 6개 = [held in her hand near her chest, fingers wrapped around it | held in both hands at chest level | raised in one hand beside her face, her hand clearly gripping it | held in one hand just below her chin, her hand visible | resting in her open palm at chest level | held in one hand at the bottom edge of the frame]
- **배경** (480가지): color 40개 = [burnt orange | sage green | dusty pink | mustard yellow | cobalt blue | deep teal | lavender | brick red | mint green | charcoal navy | warm cream | tangerine | baby blue | olive | coral | plum | butter yellow | forest green | periwinkle | terracotta | slate gray | peach | wine red | aqua | lilac | ochre | dusty blue | salmon | moss green | ink blue | sand | cherry red | pistachio | smoky purple | teal blue | blush | pumpkin | stone gray | deep indigo | lemon]; style 12개 = [solid flat color | flat color with a subtle halftone dot texture | two-tone diagonal split with a slightly darker shade | flat color with a few tiny hand-drawn stars | flat color with a soft paper grain texture | flat color with faint diagonal pen hatching | flat color with a soft vignette of the same hue | flat color with a large faint circle shape behind her head | flat color with tiny scattered dots | flat color with a soft vertical gradient of the same hue | flat color with a risograph-style grain | flat color with a few loose brush strokes]
- 배경 색 HEX: burnt orange=#bc4527, sage green=#9caf88, dusty pink=#d8a7a7, mustard yellow=#d9a63a, cobalt blue=#2f55b4, deep teal=#1f6f6b, lavender=#a99bd3, brick red=#a63d2f, mint green=#9fd8c0, charcoal navy=#232b3d, warm cream=#efe3cc, tangerine=#ef8a3c, baby blue=#9cc4e4, olive=#6f7a3a, coral=#f07f6b, plum=#6b3b5e, butter yellow=#f3dc8c, forest green=#2f5d3a, periwinkle=#8c99e0, terracotta=#c86b4a, slate gray=#6b7480, peach=#f5b994, wine red=#6e1f2c, aqua=#5fc6c9, lilac=#c8a2c8, ochre=#c78d2c, dusty blue=#7d97b3, salmon=#f2907a, moss green=#6b7d45, ink blue=#1c2b4a, sand=#d8c39a, cherry red=#b3202f, pistachio=#b5cf8f, smoky purple=#6d5a7a, teal blue=#2b7a8c, blush=#f0c4c0, pumpkin=#d9692b, stone gray=#9a9a92, deep indigo=#2c2f6b, lemon=#f2e36b
- 옷 색 HEX: pale blue=#a9c8e8, cream=#efe6d2, charcoal=#3b3d42, olive=#6f7a3a, navy=#22305a, mustard=#d9a63a, sage=#9caf88, dusty pink=#d8a7a7, lavender=#a99bd3, rust=#a8532f, oatmeal=#d9cbb0, black=#151515, white=#f4f4f2, heather grey=#a3a3a3, forest green=#2f5d3a, burgundy=#6e1f2c, baby blue=#9cc4e4, camel=#b98a55, mint=#9fd8c0, denim blue=#4a6fa5, butter yellow=#f3dc8c, coral=#f07f6b, plum=#6b3b5e, chocolate brown=#5a3a2a
