# Mac test checklist (Control Center + voice)

Thanks for testing! This branch adds Mac versions of the two Windows-only extras. Nothing here changes how Jarvis himself installs.

## Before you start
- If Claude won't take the ZIP, upload JARVIS_SETUP_PROMPT.txt, JARVIS_CHARTER_TEMPLATE.md and this file instead.
- Claude's instructions box is in Settings > Your Claude.
- Install Jarvis on Claude the normal way (GETTING_STARTED.md, Claude section), with the vault in a folder on your Mac.
- Copy the `control/` and `voice/` folders from this ZIP into that vault folder, and copy `control/SETTINGS.json` to the top of the vault if it isn't there yet.

## Control Center
1. Double-click `control/Jarvis Control Center (Mac).command`.
   - First time only: macOS may say it can't check the file for malware. Click Done, then open System Settings > Privacy & Security, scroll down to Security, click Open Anyway next to the file's name, enter your Mac password if asked, and open the file again. (Right-click > Open no longer works on recent macOS.)
2. A list of settings appears. Change Dry Wit, Formality and Address, then choose **Save and close**.
3. Open `SETTINGS.json` in TextEdit: do the new values show, with "updated_by": "Control Center (Mac)"?
4. In Claude, tell Jarvis "reload settings". Does he confirm the change?
- Note anything that looks wrong, any error text, and your macOS version (Apple menu > About This Mac).

## Voice
1. Double-click `voice/Jarvis Voice On (Mac).command`. Do you hear "Voice is on."?
2. Open `voice/speak.txt` in TextEdit, type a sentence, save. Is it spoken within about two seconds?
3. Ask Jarvis to turn spoken voice on, and check that he writes speak.txt with each reply.
4. Run `voice/List Jarvis Voices (Mac).command`. Does it list voices?

## Report back
What worked, what didn't, exact error messages, and your macOS version.
