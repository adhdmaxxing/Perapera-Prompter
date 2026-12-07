<img src="docs/images/banner.png" alt="Perapera Prompter">

# Perapera Prompter

A teleprompter for Android that follows your voice. Read out loud and the text keeps up.
It waits while you improvise, catches up when you return to the script, and goes back with
you when you redo a line.

Speech recognition runs on the phone, so your audio never leaves it. There is no account.
ぺらぺら (*perapera*) is Japanese for speaking fluently.

<img src="docs/images/screens.png" alt="The script library, a script being read, the paused controls and the language choice">

## Following your voice

- Works in English and French, offline once the speech model is downloaded.
- Copes with misread words and with words the microphone missed. It was built for a phone
  sitting a few meters away on a camera rig.
- Understands numbers as you say them: 80 matches "quatre-vingts".
- Detects each script's language. You can also set it in the script.
- Can start scrolling when you start reading.
- Goes back one screen when you say "Go back, go back" or "Command rewind" (in French,
  "Retour retour" or "Commande recul"), even while paused.

Timed scrolling at a fixed speed is there too, and needs no model.

## Your scripts

Write in the app, paste, share text from another app, or import a .txt, .md or .docx file.
Google Docs work if you send a copy as .docx.

You can also point the app at a folder of Markdown files, such as an Obsidian vault synced to
the phone. Headings become sections. `%%comments%%`, `[bracketed text]` and cues like
`(pause)` show up dimmed, and the prompter never waits for you to say them. Each file can set
its own `lang`, `wpm`, `font-scale` and `mirror` in the frontmatter.

## On the rig

- Mirrors horizontally or vertically for beam-splitter glass.
- The reading area shrinks to fit a glass smaller than the phone. Drag its edges; portrait and
  landscape each keep their own frame.
- Rotates with one tap, even with the system rotation lock on, without restarting the take.
- Bluetooth remotes, page turners, foot pedals and keyboards work. You choose what their keys,
  the volume buttons, double-tap and long-press do.
- After a take, you see how long it ran, your words per minute, the time per section, and how
  often you improvised or went back.

## Install

Download the APK from [Releases](https://github.com/adhdmaxxing/Perapera-Prompter/releases/latest).
You need Android 10 or newer on an arm64 phone. The first time you open it, the app asks which
language you record in and downloads that speech model (71 MB each).

Perapera Prompter used to be called Teleprompter. New versions install over the old app and
keep your scripts and settings.

## Build

You need JDK 17 and the Android SDK (platform 36).

```
./gradlew :app:testDebugUnitTest :app:assembleRelease
```

The APK lands in `app/build/outputs/apk/release/`. The code that matches speech to the script
is in `app/src/main/java/dev/metzook/teleprompter/follow/`. It is plain Kotlin with no Android
imports, tested by replaying recorded sessions.

[SPEC.md](SPEC.md) covers the design, the decisions and the roadmap.
[Issues](https://github.com/adhdmaxxing/Perapera-Prompter/issues) are welcome.

## License

[MIT](LICENSE). Speech recognition is [sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx)
(Apache-2.0), whose Android bindings and libraries are included in this repository. The speech
models are downloaded from Hugging Face and keep their own licenses. The fonts are Zen Maru
Gothic and Atkinson Hyperlegible Next (SIL OFL). See
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
