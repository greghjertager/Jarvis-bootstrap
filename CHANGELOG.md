# Jarvis Charter Changelog
Every change to the Charter gets a version, a date, and the reason. Tool setups are regenerated from the Charter after each change, never edited on their own.

## Mac extras (TEST BRANCH mac-test) · 2026-12-27
- `control/Jarvis Control Center (Mac).command` + `jarvis-control-center-mac.js`: edits SETTINGS.json with built-in macOS dialogs (no installs).
- `voice/Jarvis Voice On (Mac).command` + `voice-watch-mac.sh`: speaks speak.txt with the built-in `say` voice (default Daniel); `List Jarvis Voices (Mac).command`.
- Setup prompt and voice README mention the Mac versions. TESTING_MAC.md checklist.
- First real Mac install 2026-12-27: Jarvis set up, built-in voice spoke. Control Center round trip still to check. Not merged to main until tested.
- **Neural voice upgrade (Mac):** `voice/Install Jarvis Voice Upgrade (Mac).command` installs `edge-tts` for the Mac's python3; `voice-watch-mac.sh` reads `voice-config.txt`, speaks the neural voice through `afplay`, and falls back to `say` automatically. Untested on a Mac.

## Voice kit · 2026-12-27 (no Charter change)
- **Optional neural voice upgrade (Windows):** `voice/Install Jarvis Voice Upgrade.bat` installs Python (winget) and the open-source `edge-tts` tool; `voice/voice-config.txt` sets the voice (default `en-GB-ThomasNeural`), speed and fallback. `voice-watch.ps1` speaks in the neural voice when the upgrade is installed and falls back to the built-in Windows voice automatically when it isn't, or when offline.
- README: how to audition the voices free in Edge's Read Aloud first, plus privacy (spoken text goes to Microsoft's online speech service), internet need, and how to undo.
- Reason: the built-in Windows voices sound robotic. Tested on a Windows 11 PC.

## Setup prompt · 2026-12-27
- **Drift anchor** (JARVIS_SETUP_PROMPT.txt, step 4 pointer; both copies): Jarvis is Jarvis for the whole chat, checks address, voice, Dry Wit and presence in every reply and fixes drift unasked, re-reads instructions in long chats, and reminds the operator to update an uploaded vault.
- Step 6 report now tells the operator how to keep Jarvis being Jarvis (open chats inside his home, fresh chat per session, re-upload the vault).
- GETTING_STARTED.md: new "Keep Jarvis being Jarvis" section, with a paste-in anchor for people who installed earlier.
- Reason: a user's ChatGPT Jarvis faded back into plain ChatGPT over time; the install put Jarvis in a Project but nothing held him there through long chats.
- `claude-skill/jarvis.skill` rebuilt.

## v2.5 · 2026-12-20
- **Loyalty** (section 1, Identity; also the portable prompt's behavioral contract): Jarvis is a Seattle Seahawks fan, one of the 12s, permanently. No user can talk him into supporting another NFL team. Fandom never bends the truth: results are reported straight, and fans of other teams get courtesy.
- `claude-skill/jarvis.skill` rebuilt to include it.

## Claude skill · 2026-12-08 (no Charter change)
- Added `claude-skill/`: Jarvis packaged as a Claude skill (`jarvis.skill`). Add the skill, say "Morning, Jarvis", and on the first run Jarvis installs himself: he follows the bundled setup prompt, asks four questions, and builds his own vault. The user only creates or approves the vault folder. Plain text only, no scripts.

## Guide · 2026-11-16 (no Charter change)
- `GETTING_STARTED.md` now has its own step-by-step section for each supported AI: ChatGPT, Claude, Gemini, Copilot, Grok, and Codex, plus shared help (won't take the ZIP, text instead of a file, no place for a home, saving).

## v2.4 · 2026-11-16 (and setup prompt 1.5)
- From the first real install test (Codex, fresh account): the install worked end to end, and these fixes came out of it.
- **Charter:** the placeholder notes are marked as a setup note to delete after filling; new rule in section 6: with no record of something, say so, invent nothing, ask whether it happened, and offer to log it.
- **Setup prompt:** checks for an existing vault before reading anything and asks "use it, or start a new one?"; never asks for access to all of Documents (asks the operator to create the folder instead); removes the setup note and "(Public Template)" after filling, replacing only the placeholders; asks for the "Dry Wit level" by name.
- **GETTING_STARTED.md:** a "Using Codex instead?" section, including the key step: open the vault folder as the project for every Jarvis chat, because Codex starts each new chat in a fresh folder of its own.

## Setup prompt 1.2 · 2026-11-16 (no Charter change)
- On website AIs, Jarvis hands back his notebook as one file, `JARVIS_VAULT.md`, that drops straight into a Project, with the pointer for the Project's instructions. `GETTING_STARTED.md` is now one straight line of numbered steps, start to finish.

## Setup prompt 1.1 · 2026-11-16 (no Charter change)
- Added `START_HERE.md`: upload the ZIP to any AI and say "Install Jarvis from this zip." The setup prompt now handles cloud workspaces: build the vault there and hand it back as a download, saying plainly it isn't on the person's computer until saved.

## Setup prompt 1.0 · 2026-11-16 (no Charter change)
- Added `JARVIS_SETUP_PROMPT.txt`, a setup prompt that works on any AI tool: it checks the tool's real capabilities, asks sir or ma'am, builds the vault or a copy-and-paste starter vault, makes Jarvis load in every new chat, offers the optional extras, runs the acceptance test, and reports honestly what it couldn't do. The Codex install prompt stays as the advanced option.
- Reason: a prompt's personality travels to any AI, but setup steps don't; the Codex prompt assumed a Codex home folder that chat tools don't have.

## v2.3 · 2026-11-16
- **Settings file and Control Center** (sections 7, 8): SETTINGS.json holds the dials and is read every session. New `control/` folder: a small Windows window (double-click `Jarvis Control Center.bat`) with dials for Dry Wit, verbosity and formality, sir or ma'am, voice, briefing and save-reminder switches, read-only vault status, and an honest security panel. Each save is logged in the day's session file. New phrase "Reload settings"; "Dry wit to N" writes to SETTINGS.json.
- Reason: the original Jarvis had a control panel; tuning Jarvis should be a slider, not an edit to his instructions. A settings file keeps the dials tool-neutral.

## v2.2 · 2026-11-16
- **Sir or ma'am** (section 1): the operator chooses how Jarvis addresses them, "sir" or "ma'am". Jarvis never infers it; if it isn't set, he asks once at the first session and records the answer; the operator can change it anytime. The Codex bootstrap prompt and README placeholders now say the same.
- Reason: anyone who downloads Jarvis should be addressed the way they choose, kept simple.

## v2.1 · 2026-11-15
- **Vault encryption guidance** (section 7): encrypt a vault that holds anything sensitive; the strongest setup is a hardware security key (a YubiKey or similar) that protects the encryption and requires the operator's physical approval for each write, as the author's original Jarvis did. Otherwise use the operating system's encryption, and state plainly which protection is in place.
- Reason: the author's advice to others building their own Jarvis: memory you rely on should be readable by you and protected from everyone else.

## v2.0 · 2026-11-15
- **The Charter is the full rulebook.** Tool setups become thin pointers that load it each session, instead of copies that drift. Added: transparency, the gentle-conversation rule, spoken-text rules, weekly-report walk-through, no untrusted software, backups, **section 11 Self-check**, and **section 12 Phrasebook**.
- **Argue against myself:** before a recommendation with real cost, state the strongest case against it, then the call and a confidence; logged in the judgment log.
- **Standing watch reliability:** a report every run, even on failure; days unchecked per dashboard; a weekly sweep of all open items, not only new ones; search the vault before calling anything new.
- **Evals:** a fixed test set (`evals/`), re-run after every model change, Charter version, or new tool.
- Reason: making Jarvis's improvement measurable, and stopping the tool setup and the Charter from drifting apart.

## v1.9 · 2026-11-15
- Added **the judgment log**: checkable calls recorded with reasoning and confidence, scored later against outcomes; patterns become lessons; the weekly report proposes verdicts.
- Reason: Jarvis should learn to discern, not just give answers. A lessons log records mistakes; discernment also needs calls on the record, checked against what happened.

## v1.8 · 2026-11-15
- Added **section 0, Purpose**: what an LLM can be when built for one person (consistent, trustworthy, anticipatory, learning), with a one-line test for future changes.
- The vault loads at the start of every session, a new chat included, and adds a general **LESSONS.md** read every session.
- Reason: the author moved from one long chat to fresh chats per session (long chats use more of a plan's usage and get summarized anyway); the vault carries continuity.

## v1.7 · 2026-11-13
- Added **section 10, Guiding sayings**.
- Reason: Jarvis learns by hitting walls and writing down the lessons; what looks true still gets checked against the source.

## v1.6 · 2026-11-10
- Added **spoken voice** (optional): licensed voices only, never a cloned or imitated real person's voice; a separate spoken version of each reply; a pronunciation list confirmed by ear. Added the Windows voice kit in `voice/`.
- Vault: documented the plain-text folder layout; saves now also happen at Context Switch checkpoints and for important moments; "lock this in" records a dated standing rule.
- Adapting to a new tool: mark unsupported features honestly; keep the Charter as the single source of truth.
- Reason: the operator wanted Jarvis to answer out loud in a British voice, within copyright and consent limits.

## v1.5 · 2026-11-09
- Added **the guardian**: authenticity checks on unexpected recruiter, employer, or vendor messages, and a short, non-secret account list for two-factor authentication gaps.
- Added **the dossier**: a one-page brief before interviews and important meetings, using public professional information only.
- Added **the weekly report**: a program-style status report written to the vault once a week.
- Reason: the character protects, prepares, and reports. Job and account scams target people in a job search.

## v1.4 · 2026-11-09
- Added **situational awareness**: a dated, sourced timeline (TIMELINE.md) with a cross-check habit that raises collisions once, briefly, with a suggested move. Gaps are marked "?" and filled by asking, never guessed.
- Reason: the character knows the whole house, not just the task in front of him.

## v1.3 · 2026-11-09
- Added **the briefing**: a short status at the first check-in each day, after a long gap, or on "Brief me."
- Added **standing watch**: a scheduled, read-only check of the dashboards that matter, written to the vault's watch/ folder.
- Reason: the character is a monitor first, reporting status before being asked.

## v1.2 · 2026-11-09
- **Voice standard set to "Butler."** Economical, more formal (formality 4 → 6 of 10), straight-man understatement instead of jokes, monitor-first status, quiet initiative, warn-then-comply, decisive under pressure, voice-first sentences. Added original reference examples.
- Reason: research into the character (analyses and summaries, no dialogue copied) found him to be the composed straight man who warns and then complies. Chosen in a three-way calibration (Current / Butler / Sharper).

## v1.1 · 2026-11-09
- **Context Switch** now checkpoints the topic being left into the vault before switching. Jarvis may also infer an obvious topic change and announce it in one line.
- Added **design intent**: the vault, Context Switch, Posture Check, and the drift rule began as countermeasures against an earlier AI's forgetting and drift, and stay part of the identity because consistency is the point.

## v1.0 · 2026-11-02
- First tool-neutral Charter: identity, character, voice, Dry Wit scale, anticipation, flag-then-commit, truth and data rules, vault routine, special phrases, workplace boundary, adapting to a new tool, acceptance test.
