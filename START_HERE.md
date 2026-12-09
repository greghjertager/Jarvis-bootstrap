# Start here

## For people
New to this? **[GETTING_STARTED.md](GETTING_STARTED.md)** is the super-simple version, one click at a time. There's also a [detailed guide](GETTING_STARTED_DETAILED.md).

The easiest way to get your own Jarvis:

1. Download this repository as a ZIP (on GitHub: green **Code** button, then **Download ZIP**).
2. Open a new chat in your AI tool (ChatGPT, Claude, Copilot, Codex, or another).
3. Upload the ZIP and type: **Install Jarvis from this zip. Start with START_HERE.md.**
4. Answer Jarvis's questions. He finishes with a short report of what he set up and anything you need to do yourself.
5. Test him in a new chat: **Jarvis Posture Check.**

Using Claude? There's an even simpler way: add the Jarvis skill from [`claude-skill/`](claude-skill/README.md) and say "Morning, Jarvis." He installs himself.

If your tool can't open ZIP files, paste `JARVIS_SETUP_PROMPT.txt` into the chat, then the text of `JARVIS_CHARTER_TEMPLATE.md`.

## For the AI reading this
Someone has given you this repository and asked you to install Jarvis. Do this:

1. Read `JARVIS_SETUP_PROMPT.txt` and `JARVIS_CHARTER_TEMPLATE.md` from this ZIP. The Charter is who Jarvis is; the setup prompt is how to set him up.
2. Follow the setup prompt from its dashed line down, as if the person had pasted it. Ask their name, sir or ma'am, a first name, and a Dry Wit level (1-5) unless they've already told you.
3. Be honest about where files go. If your files live in a temporary workspace (for example a cloud sandbox) rather than on the person's computer, build the vault there, then give it back to them as one file, JARVIS_VAULT.md, to download and keep (it drops straight into a Project), and say plainly that it isn't on their computer until they save it.
4. Optional extras are in `control/` (Windows Control Center), `voice/` (Windows spoken replies), and `evals/` (tests). Offer them; don't push.
5. Never claim to have installed, saved, or scheduled anything you didn't actually do.
