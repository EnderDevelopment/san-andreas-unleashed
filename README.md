# San Andreas Unleashed — FiveM Camp Map Resource

San Andreas Unleashed is a standalone FiveM map resource that spawns a small camp site — a tent, campfire, folding chairs, wooden crates, a generator and a trash bin — at a fixed location near the docks. The map is fully configurable: every prop, position and heading lives in a single objects file, and the whole camp can be relocated at runtime by triggering a single event, which every connected player receives automatically. The resource cleans up after itself when stopped and waits for the world to load before spawning objects, making it a lightweight and safe addition to any GTA5 FiveM server.

## Install

1. Drop the `camp_map` folder into your server's `resources` directory.
2. Add the following line to your `server.cfg`:
   ```
   ensure camp_map
   ```
3. Restart the server.

## Use

**Move the whole map** — run this from any server script:
```lua
TriggerEvent('map:requestMove', vector3(100.0, 200.0, 0.0))
```
Every connected client will respawn the camp at the given offset.

**Edit the objects** — open `objects.lua` and add, remove or change entries in `Config.Objects`. Each entry looks like this:
```lua
{ model = 'prop_tent_01a', coords = vector4(x, y, z, heading) }
```
Restart the resource after editing for the changes to take effect.

---

More FiveM resource projects by EnderDevelopment: https://github.com/EnderDevelopment

Project page: https://dash.enderdevelopment.com/community/84d816e2-bdd6-4431-9d9e-79e5a35e7654?utm_source=github&utm_medium=readme&utm_campaign=auto_publish&utm_content=84d816e2-bdd6-4431-9d9e-79e5a35e7654
