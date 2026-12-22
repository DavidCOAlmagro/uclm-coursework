# Railway control simulation (Ada)

Concurrent and Real-Time Programming · University of Castilla-La Mancha (UCLM) · 2025/2026

**Authors:** David Calzado Olmo, Ignacio Romero Torres

Simulates a station with a single track in and out and a few platforms, shared by several trains at the same time. Each train runs as an Ada task, and the program coordinates who uses the track and the platforms.

![Statistics and events printed by the program](../docs/railway-output.png)

*Part of a run from May 2026.*

## How it works

```mermaid
flowchart LR
  A["Train arrives"] --> B["Single track<br/>one train at a time"]
  B --> C["Platform<br/>express, regional, freight"]
  C --> D["Single track<br/>on the way out"]
  D --> E["Train leaves<br/>and comes back later"]
  E --> A
  M["Monitor"] -. "prints the state every 2 s" .-> B
  M -.-> C
```

- **Single track:** a protected object lets one train through at a time and alternates between trains entering and leaving, so neither side is blocked.
- **Platforms:** each type of train has its own queue. After three trains in a row that are not freight, express trains wait until a freight train has had its turn.
- **Station controller:** a task that counts arrivals and departures using rendezvous.
- **Clean stop:** after 60 seconds the trains waiting at a barrier are released, with no `abort`.

My part included the fair turns on the single track, the trains coming back after leaving, and the Makefile.

## Project structure

```
src/
├── main.adb
├── config.ads                          simulation parameters
├── logger.ads        / logger.adb
├── controllers.ads   / controllers.adb station controller
├── monitor.ads       / monitor.adb     periodic status monitor
├── single_tracks.ads / single_tracks.adb
├── platforms.ads     / platforms.adb
├── trains.ads        / trains.adb
└── Makefile
```

## Build and run

Requires GNAT. From the `src/` directory:

```
make        # compile
make exec   # run
```

## Stress scenarios

Edit the constants in `src/config.ads` and recompile.

| Scenario | `Num_Trains_Express` | `Num_Trains_Regional` | `Num_Trains_Freight` | `Num_Platforms` |
|---|---:|---:|---:|---:|
| Saturation | 4 | 3 | 3 | 2 |
| Slack | 1 | 1 | 1 | 5 |
| Express flood | 8 | 0 | 2 | 2 |
