# Jarvis as a Claude skill

The easiest Jarvis install for Claude: one file, one hello.

1. Download `jarvis.skill` from this folder. (The skill is named "jarvis-for-you" inside Claude, so it never clashes with a skill you may already call "jarvis".)
2. Add it to Claude as a skill (see Claude's help pages for where skills are added in your plan and app).
3. Use the Claude desktop app if you want the vault on your own computer: reading and writing local files needs a paid plan and the desktop app.
4. Open a new chat and say: **Morning, Jarvis.**

On the first run Jarvis asks four questions, asks for access to a "Jarvis Vault" folder (create it in your Documents if he asks you to), builds his own vault, and runs a quick test. After that, every new chat starts with "Vault loaded."

The skill is plain text you can read before you install it: `jarvis/SKILL.md` (how each session starts), `jarvis/JARVIS_SETUP_PROMPT.txt` (the installer) and `jarvis/JARVIS_CHARTER_TEMPLATE.md` (who Jarvis is). No scripts run.

To rebuild the package after editing: zip the `jarvis` folder and rename the zip to `jarvis.skill`.
