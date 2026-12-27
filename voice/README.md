# Jarvis voice kit (Windows and Mac, optional)

Lets Jarvis answer out loud while you keep typing in your AI tool. Out of the box it uses the text-to-speech voices built into Windows: no downloads and no voice cloning. An optional upgrade gives it a far more natural voice (below).

## How it works
1. Your AI tool must be able to write a file on your computer (for example, through a desktop app that links the chat to a local folder).
2. Double-click **`Jarvis Voice On.bat`**. A window opens and the voice says it's on. Leave the window open.
3. With each reply, Jarvis also writes a short spoken version to `speak.txt` in this folder. The script notices the change and reads it aloud within a second or two.
4. Close the window to turn voice off.

## Choosing a voice
- Run **`List Jarvis Voices.bat`**. It writes `voices.txt` listing the voices installed on your PC.
- The script defaults to *Microsoft George* (English, UK). To add it: Settings → Time & language → Language & region → add English (United Kingdom) with text-to-speech selected.
- To use another built-in voice, change `fallback` in `voice-config.txt` to part of its name.

## Optional: natural neural voice upgrade
The built-in voices sound robotic. Microsoft's neural voices (the ones Edge uses for Read Aloud) sound like a person.
1. **Audition first, free, no install:** open any web page in Microsoft Edge, press Ctrl+Shift+U (Read aloud), open **Voice options**, and try the **English (United Kingdom) ... Natural** voices. Thomas and Ryan are the British men.
2. Put the one you like in `voice-config.txt` (`voice = en-GB-ThomasNeural` is the default), and set `rate` (`-5%` is slightly slower).
3. Double-click **`Install Jarvis Voice Upgrade.bat`** once. It installs Python (through Windows' own installer, winget) if needed, then the free open-source `edge-tts` tool, and plays a test line.
4. Close and reopen **`Jarvis Voice On.bat`**.

Things to know:
- **Privacy:** with the upgrade, the spoken text is sent to Microsoft's online speech service to be voiced. Don't use it if that matters for what Jarvis says aloud.
- **Needs the internet.** If the service is down or you're offline, Jarvis falls back to the built-in voice automatically.
- `edge-tts` is a community tool that uses Edge's speech service unofficially; Microsoft could change or block it. The fallback keeps Jarvis talking if that happens.
- To undo, delete the `voice` line from `voice-config.txt` or uninstall edge-tts (`py -m pip uninstall edge-tts`).

## Pronunciation
If the voice says a name wrong, add a line to `pronounce.txt` (`Written = Say-it-like-this`), try a few spellings by ear, then restart the voice window. Jarvis can also spell the name phonetically when it writes `speak.txt`.

## Limits
- Turn-based, like a walkie-talkie: it speaks after each reply. It doesn't listen, and it can't be interrupted mid-sentence.
- Speaks only while the window is open and the AI tool can reach the folder.
- To talk instead of type, use Windows dictation (Windows key + H).


## On a Mac (test version)
1. Same idea: your AI tool must be able to write `speak.txt` in this folder.
2. Double-click **`Jarvis Voice On (Mac).command`**. A Terminal window opens and the voice says it's on. Leave it open; close it to turn voice off.
3. **First time only:** First time only: macOS may say it can't check the file for malware. Click Done, then open System Settings > Privacy & Security, scroll down to Security, click Open Anyway next to the file's name, enter your Mac password if asked, and open the file again. (Right-click > Open no longer works on recent macOS.)
4. The default voice is **Daniel** (British English), which ships with macOS. Run **`List Jarvis Voices (Mac).command`** to see the others, then change `VOICE="Daniel"` at the top of `voice-watch-mac.sh`. More voices: System Settings > Accessibility > Spoken Content > System voice > Manage Voices.
5. **Optional neural voice (test):** set `voice` in `voice-config.txt` (default `en-GB-ThomasNeural`), then double-click **`Install Jarvis Voice Upgrade (Mac).command`** once and reopen the voice window. Same privacy and internet notes as the Windows upgrade above; it falls back to the built-in voice by itself.
5. `pronounce.txt` works the same way.
