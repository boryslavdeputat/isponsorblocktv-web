<img src="assets/icon.svg" width="128" height="128" alt="iSponsorBlockTV Web icon">

# iSponsorBlockTV Web

**Fork of [iSponsorBlockTV](https://github.com/dmunozv04/iSponsorBlockTV) with a web setup page: mute and skip YouTube ads and sponsor segments on Apple TV and other TVs.**

[Українською](README.uk.md) · [Original README](README.upstream.md)

It connects to the YouTube app on the TV like a phone remote. No DNS changes, so the YouTube app keeps working.

- Mutes ads and presses **Skip Ad** as soon as it appears
- Skips sponsors, self promotion and subscribe reminders (SponsorBlock)
- **Web setup page** on port 8797: add a TV in the browser, no terminal needed
- The service restarts itself after you save new settings

## Install

**Home server app store:** add `https://github.com/boryslavdeputat/isponsorblocktv-web` as a community app store and install **iSponsorBlockTV**.

**Docker:**

```bash
git clone https://github.com/boryslavdeputat/isponsorblocktv-web
cd isponsorblocktv-web/web
docker compose up -d
```

Then open `http://<server-ip>:8797`.

## Add a TV

1. On the TV: YouTube > Settings > **Link with TV code**
2. Open the setup page > **Add device** > enter the code
3. Press **Save** at the bottom (without it nothing is stored)

## Notes

- Pair each TV with **one** server only. Several servers on the same TV fight over mute and skip.
- With plain Docker the setup page has no password: keep it inside your home network.
- Image `ghcr.io/boryslavdeputat/isponsorblocktv-web` (amd64 + arm64) = upstream image + [ttyd](https://github.com/tsl0922/ttyd) + `web/` scripts.
- iSponsorBlockTV is GPL-3.0 by dmunozv04. This fork adds the setup page and packaging.
