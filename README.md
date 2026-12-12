# Site Guard test page (FreeGiftz Shop)

A fake "malicious" website for testing the **Site Guard** Chrome extension. Every attack on it is fake and harmless:

- **Password stealer + keylogger**: a script from another website (cdn.jsdelivr.net) watches the password box and your typing as soon as the page opens.
- **Hidden crypto-miners**: a known miner address (coinhive.com), a WebAssembly "miner", a miner worker, 16 workers at once, and a mining-pool message. None of them mine anything.
- **Password leaks**: fetch, image URL, beacon and a login form that send the password to `collector.invalid` (an address that cannot exist).
- **Pop-ups and redirects**: a pop-up ad tab, a hidden link click, a "click anywhere" ad trap, and two redirects that try to move you to example.com by themselves.
- **Permissions**: clipboard, camera, microphone, screen, location, notifications, MIDI, pointer lock, keyboard lock, folder and file pickers, USB, and a download that starts by itself.

**Only type a fake password.**

## Online
GitHub Pages: https://ikramarshad.github.io/site-guard-test/

## On your computer
Double-click `start-local.bat` (needs Python). It serves the page on `http://localhost:8000` and the "attacker" script on `http://127.0.0.1:8001`, so the attacker counts as a different website. Opening `index.html` directly from disk does not work, because then there is no second website.
