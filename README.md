# Raceline

A daily F1-style qualifying game that runs in the browser. Everyone gets the same new circuit every day at midnight UTC. You get three laps, and your best one counts.

The whole game is one HTML file with no build step and no dependencies: low-poly 3D drawn on a canvas, synthesized audio, and a touch joystick for phones.

## Play

Open `index.html` in a browser, or serve the folder:

```bash
python3 -m http.server 8000
# then open http://localhost:8000
```

## Controls

| Action | Keyboard | Touch |
| --- | --- | --- |
| Steer | Arrow keys or A / D | Joystick (left) |
| Gas / brake | Up / Down or W / S | Joystick up / down, or the buttons |
| Boost | Space or Shift | BOOST button |
| Restart | R | Restart button |
| Pause and settings | Esc or P | SETTINGS button |
| Camera (chase, onboard, top-down) | V | CAM button |
| Mute | M | SOUND button |
| Racing line (random circuits) | L | LINE button |

## Features

- **Daily circuit:** generated from the UTC date, so it's the same for every player. It's built from real F1 corner types: hairpins, chicanes, esses, double apexes, sweepers and more.
- **Qualifying:** best of three laps, with purple, green and yellow sector times and a share string of emoji squares.
- **Ghosts:** race your personal-best ghost, and on the online version a rival's ghost too.
- **Garage:** pick from 11 fictional teams with liveries, plus a country, driver number and helmet colour.
- **Crashes:** hit a wall hard and the run ends. Wheels and wings come off depending on what hits first.
- **Effects:** sparks, wingtip vortex trails, brake glow, exhaust flames, team radio with subtitles, crowd noise, and a different engine note for each team.
- **Settings:** steering sensitivity and speed, joystick dead zone, field of view, volume, radio mode and graphics quality.

## Seeded drivers

The daily leaderboard always includes 114 seeded drivers so the board never looks empty. Their lap times and ghosts are generated in the browser from each day's circuit, using the car's own physics limits. They are never written to the database. See `fieldRoster()` in `index.html`.

## Online features

The leaderboard, sign-in and rival ghosts work in two places:

- **On the web (for example GitHub Pages):** the game uses Supabase. Players are signed in as guests automatically, and each browser keeps its own guest account. The project URL and publishable key are at the top of the online section in `index.html`. The publishable key is meant to be public. Never put the secret or `service_role` key in the code.
- **Inside Claude:** the game uses the Claude artifact runtime (`window.claude`) instead.

If neither is reachable, the game runs offline. Your best times and your own ghost are saved in the browser.

### Supabase setup

1. In Supabase, go to **Authentication → Sign In / Providers** and turn on **Allow anonymous sign-ins**.
2. Run `schema.sql` in **SQL Editor**.
3. Optional Google sign-in: configure the Google provider, turn on **Manual linking** so guests keep their laps, then set `SB_GOOGLE = true` in `index.html`.
4. After hosting, add the site's address in **Authentication → URL Configuration**.

## Deploy

It's a static site, so any static host works:

- **GitHub Pages:** go to Settings → Pages → Deploy from branch → `main` / root.
- **Vercel, Netlify or Cloudflare Pages:** import the repository. No build command is needed.

## Notes

The team names and liveries are fictional. There are no real F1 team names, logos or trademarks.
