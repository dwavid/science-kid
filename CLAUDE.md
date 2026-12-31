# Science Man

A 2D platformer where you play as a scientist. Each world is a field of science:
astronomy first, then chemistry, biology, physics and geology.

Built with **Godot 4.6** and GDScript. Playable at https://dwavid.github.io/science-man/

## Git

I'm the sole contributor on this project, so changes can go straight to `main`.
No feature branches or pull requests are needed. Pull before starting work, since
I also edit the project in the Godot editor.

## Deploying

Every push to `main` runs `.github/workflows/deploy.yml`, which exports the web
build and publishes it to GitHub Pages (Pages source: GitHub Actions).

- The web export is single-threaded (`export_presets.cfg`), as GitHub Pages needs.
- A Godot version change means updating `GODOT_VERSION` in the workflow.

## Layout

- `scenes/`, `scripts/`, `assets/` (`killzone.gd` sits at the root)
- `scenes/game.tscn`: the first level (astronomy, on an ice planet)
- `scripts/game_manager.gd`: score, oxygen, messages, teleport and restart

## Ideas

`ideas/backlog.md` is the backlog of game ideas from me and my son
(`ideas/README.md` explains the format). Check it when asked what to build next.
When you implement an idea, mark it `[x]` and move it to **Done**. Don't build
an idea just because it's listed; wait until asked.

## Current level

- Start at the base, collect space rocks, then reach the teleporter at the far right.
- The goal counts points (rock 1, rare 10, ultra rare 50). Change `rock_goal`
  on the `GameManager` node; the default is 50.
- Oxygen drains over time and bubbles refill it.
- Background layers are `Parallax2D` nodes under `Background`: stars, mountains,
  ice ground. Keep `follow_viewport` on, or they scroll faster than the level.

## Checking changes

- Import and export headlessly with Godot 4.6 to catch script and scene errors.
- For visual changes, run the game under `xvfb-run` with
  `--rendering-driver opengl3` and look at screenshots before pushing.
- After pushing, confirm the deploy workflow succeeded.

## Open items

- Platform look: keep the floating blocks, or make more varied ice terrain?
- Organize scenes and assets by world before adding the next one.
- Controls are keyboard only (no touch support).
- Check the licenses of third-party art, music and fonts.
- `base.png` and `teleporter.png` are placeholder art.
