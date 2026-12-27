// Jarvis Control Center (Mac). Run it with "Jarvis Control Center (Mac).command".
// Edits SETTINGS.json in the vault (the folder above control/), which Jarvis reads at the
// start of every session (Charter section 7). Uses only what ships with macOS.
ObjC.import('Foundation');

function readText(p) {
  const s = $.NSString.stringWithContentsOfFileEncodingError(p, $.NSUTF8StringEncoding, null);
  return s.isNil() ? null : s.js;
}
function writeText(p, text) {
  return $(text).writeToFileAtomicallyEncodingError(p, true, $.NSUTF8StringEncoding, null);
}

function run(argv) {
  const app = Application.currentApplication();
  app.includeStandardAdditions = true;
  const title = 'Jarvis Control Center';
  const vault = (argv && argv[0]) ? argv[0] : null;
  if (!vault) { app.displayAlert(title, { message: 'Could not find the vault folder.' }); return; }
  const path = vault + '/SETTINGS.json';
  const raw = readText(path);
  if (raw === null) {
    app.displayAlert(title, { message: "Couldn't read SETTINGS.json in the vault:\n" + path + "\n\nCopy control/SETTINGS.json to the top of your vault first." });
    return;
  }
  let cfg;
  try { cfg = JSON.parse(raw); } catch (e) { app.displayAlert(title, { message: 'SETTINGS.json is not valid JSON.\n\n' + e }); return; }

  const onOff = v => (v ? 'On' : 'Off');
  const wit = ['', '1: none', '2: rare', '3: occasional', '4: frequent', '5: a dry remark in most answers'];
  const range = (a, b) => { const r = []; for (let i = a; i <= b; i++) r.push(String(i)); return r; };

  function pick(prompt, items, current) {
    const r = app.chooseFromList(items, { withTitle: title, withPrompt: prompt, defaultItems: [current], OKButtonName: 'Choose', cancelButtonName: 'Back' });
    return r ? r[0] : null;
  }
  function ask(prompt, current) {
    try {
      return app.displayDialog(prompt, { withTitle: title, defaultAnswer: current || '', buttons: ['Back', 'OK'], defaultButton: 'OK', cancelButton: 'Back' }).textReturned;
    } catch (e) { return null; }
  }

  let changed = false;
  while (true) {
    const menu = [
      'Dry Wit: ' + cfg.dry_wit,
      'Verbosity: ' + cfg.verbosity + '  (1 terse ... 10 expansive)',
      'Formality: ' + cfg.formality + '  (1 casual ... 10 ceremonial; Butler = 6)',
      'Address: ' + (cfg.address || '(ask at first session)'),
      'Name to use sometimes: ' + (cfg.alternate_address || '(none)'),
      'Spoken voice: ' + onOff(cfg.spoken_voice),
      'Briefing: ' + onOff(cfg.briefing),
      'Save reminder: ' + onOff(cfg.save_reminder),
      'Reset to defaults',
      'Save and close'
    ];
    const choice = app.chooseFromList(menu, { withTitle: title, withPrompt: 'Pick a setting to change' + (changed ? ' (unsaved changes)' : '') + ':', OKButtonName: 'Open', cancelButtonName: 'Close without saving' });
    if (!choice) {
      if (changed) {
        try {
          const b = app.displayDialog('Close without saving your changes?', { withTitle: title, buttons: ['Go back', 'Close'], defaultButton: 'Go back' }).buttonReturned;
          if (b === 'Go back') continue;
        } catch (e) { continue; }
      }
      return;
    }
    const c = choice[0];
    if (c.startsWith('Dry Wit')) {
      const r = pick('Dry Wit (1-5):', wit.slice(1), wit[cfg.dry_wit] || wit[3]);
      if (r) { cfg.dry_wit = parseInt(r, 10); changed = true; }
    } else if (c.startsWith('Verbosity')) {
      const r = pick('Verbosity (1 terse ... 10 expansive):', range(1, 10), String(cfg.verbosity));
      if (r) { cfg.verbosity = parseInt(r, 10); changed = true; }
    } else if (c.startsWith('Formality')) {
      const r = pick('Formality (1 casual ... 10 ceremonial; the Butler standard is 6):', range(1, 10), String(cfg.formality));
      if (r) { cfg.formality = parseInt(r, 10); changed = true; }
    } else if (c.startsWith('Address')) {
      const r = pick('How should Jarvis address you?', ['sir', "ma'am", '(ask at first session)'], cfg.address || '(ask at first session)');
      if (r) { cfg.address = (r === '(ask at first session)') ? '' : r; changed = true; }
    } else if (c.startsWith('Name to use')) {
      const r = ask('A first name Jarvis can use now and then (leave empty for none):', cfg.alternate_address);
      if (r !== null) { cfg.alternate_address = r.trim(); changed = true; }
    } else if (c.startsWith('Spoken voice')) { cfg.spoken_voice = !cfg.spoken_voice; changed = true; }
    else if (c.startsWith('Briefing')) { cfg.briefing = !cfg.briefing; changed = true; }
    else if (c.startsWith('Save reminder')) { cfg.save_reminder = !cfg.save_reminder; changed = true; }
    else if (c === 'Reset to defaults') {
      const d = cfg.defaults || {};
      ['address', 'alternate_address', 'dry_wit', 'verbosity', 'formality', 'spoken_voice', 'briefing', 'save_reminder']
        .forEach(k => { if (k in d) cfg[k] = d[k]; });
      changed = true;
    } else if (c === 'Save and close') {
      cfg.updated = new Date().toISOString().slice(0, 16).replace('T', ' ');
      cfg.updated_by = 'Control Center (Mac)';
      if (writeText(path, JSON.stringify(cfg, null, 2))) {
        app.displayNotification('Settings saved. Tell Jarvis "reload settings".', { withTitle: title });
      } else {
        app.displayAlert(title, { message: "Couldn't save SETTINGS.json. Nothing was changed." });
      }
      return;
    }
  }
}
