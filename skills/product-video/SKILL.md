---
name: product-video
description: Make a short photorealistic video of a person using or placing a product, with the real sign, logo or QR code printed in. Use when the user asks for a product video, a realistic video or clip, or to animate a photo, and before making, testing or showing any other video or long render.
---

# Product video

Two photos in, one 5 second clip out. A local model moves the person between a **start** photo and an **end** photo while the product panel stays blank. The real artwork is printed onto the panel last, because video models garble text and break QR codes.

Everything runs free on an Apple Silicon Mac (tested on an M1 Max with 64 GB). `scripts/setup.sh` installs the model (35 GB) into `~/.local/share/product-video`; run it if that folder is missing.

## House rules for any video or long render

These hold even when the steps below do not fit the job.

- **Plan what the result deserves first.** Do not shrink it to fit the hardware or an assumed deadline. Tell the user the time it needs and what a cheaper version loses, and let them choose. This covers renders and other long offline jobs too.
- **Realistic means phone or camera footage**: start from an AI-made photo, not a 3D render. Show the still, then a small rough video, then the full-size one.
- **People move with their whole body**: weight shifts, shoulders, hands, eyes.
- **Signs, screens, logos and QR codes use the real product files**, added after the video is made. No captions laid over the picture.
- **Show a test as a whole small scene** with sound and on-screen words, never a silent clip cut out of its story.
- **Before showing it**, do the enlarged check in step 7 and say what still looks wrong.

## 1. Brief

You need three things: what the person does from start to finish, where the video will be posted (sets shape and length), and which product image or link must appear. Ask for whatever is missing in one message.

## 2. Start photo

Generate it with an image model. Codex has a built-in image tool that costs nothing extra: in Claude Code, delegate to it and say "use your built-in image tool, no API key, no 3D rendering". 3D renders look like a video game.

Ask for a candid photo with a named lens and overcast light, an invented person mid-action, worn clothes, scuffed objects, and a **blank white panel** where the artwork goes. The panel faces the camera flat, with its proportions matching the artwork. Hands touch only its right edge, below the top third.

Make three, enlarge the hands, and pick. Print the real artwork onto the winner (step 6) and show that to the user.

Done when the user has approved the still.

## 3. End photo

Edit the start photo with the same image tool: "same photo a few seconds later, camera locked". The background, panel and any hand still holding it stay in exactly the same place. **The body must be in a clearly different pose**: weight on the other leg, shoulders turned, an arm down, eyes on the camera. If only the face changes, the person stands frozen for the whole clip.

Done when both photos are the same pixel size, and switching between them moves only the person.

## 4. Rough take

Put `start.png`, `end.png` and `prompt.txt` in one folder. The prompt describes one unhurried action joining the two photos, and says the camera is static and the panel stays blank. `example-prompt.txt` is one that worked.

```
scripts/render.sh rough DIR NAME SEED [W H FRAMES]
```

About 4 minutes at the default 768x512. Try two or three seeds, one render at a time (they share the GPU). Look at a contact sheet of each (step 7) and reject takes that lean absurdly, grab the wrong thing or hide the face.

Done when the user has seen a rough take and likes the movement.

## 5. Full size

```
scripts/render.sh full DIR NAME SEED [W H FRAMES]
```

Same arguments as the approved take. It loads that take's saved motion and only adds detail, in about 12 minutes. Keep `NAME.safetensors`: without it, the same seed at a bigger size gives a different action.

## 6. Print the artwork

```
cd scripts/printsign && go run . IN.mp4 ART.png OUT.mp4 "x,y x,y x,y x,y"
```

Use absolute paths. The corners are the panel's top-left, top-right, bottom-right and bottom-left in the first frame, within about 15 pixels at 1536 wide. `ART.png` is the finished flat sign, border included, cropped to the panel's shape.

For a still, wrap it in a one-frame video first: `ffmpeg -loop 1 -i start.png -frames:v 1 still.mp4`, print, then `ffmpeg -i printed.mp4 -frames:v 1 still.png`.

Done when it reports 0 lost frames.

This handles one flat, white, rectangular panel. Phone screens, curved packaging and coloured surfaces need new code: tell the user before promising them.

## 7. Check

Small stills hide bad hands. Enlarge each hand, the face and the artwork through the whole clip:

```
ffmpeg -i OUT.mp4 -vf "select='not(mod(n,3))',crop=W:H:X:Y,scale=420:-1,tile=6x7" -frames:v 1 sheet.png
```

Go frame by frame wherever something moves fast or a hand meets cloth or an object. Look for extra or merged fingers, duplicated objects, a face that changes, and body parts melting into clothes.

Scan the code in every fifth frame at phone width, then open the link it gives:

```
ffmpeg -i OUT.mp4 -vf "select='not(mod(n,5))',scale=1080:-1" -fps_mode passthrough q%03d.png
swift scripts/qr.swift q*.png
```

Done when every hand, the face and the artwork have been viewed enlarged through the whole clip, and every scanned frame gives the right link. Tell the user each flaw that is left, and that you checked stills rather than watching it play.

## Known problems

- Fixing a hand: end photos with the hand in its final place keep it stable. A start photo alone lets fingers drift.
- A small leftover flaw on a still background can be covered with a patch from a clean frame (ffmpeg `overlay`).
- The clip has no sound.
- LTX-2.3 is free for commercial use below $10M yearly revenue; its `LICENSE` is in the model folder.
