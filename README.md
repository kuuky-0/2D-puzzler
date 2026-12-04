# Ugly Ducklings
CS303 final project: 2D puzzler - Duck game

main idea: you play as mother duck and spawn into a tilemap
- around the tilemap exists your children of whom will be picked up when you move adjacent to them
- your children can be lost if you move, ordinally (NESW), through a path they can't follow you through
  - i.e. they collide with a wall as you move through a path
- all movement is ordinal
- there exists an 'ugly duckling' that MUST be picked up to solve the puzzle and MUST be left behind to complete the level
- at the end of the level, there will be a check of how many ducks + ugly duckings you picked up vs how many ducks were in the stage that will serve as the player's 'grade' at the end of ea. level
  - ea. ugly ducking is a minus point
  - ea. missing duck is a minus point

# Flood fill alg
- think paint bucket fill tool in MSPaint, Krita, Photoshop, GIMP, etc.
- this composes the main core of the gameplay, where it's used to check for the 'main body' of the player character and decides what can move or what will be detached

# Authors: Jingtao Li, Isaac Deshon, Samuel Grad, Jenna Reiter

# Reqs
- Godot ver 4.7.2 (updated via Steam)
- GitHub Desktop or github CLI

## Milestones (achieved)
- **Week 1 - 1.5 (10/19 - 10/28): Planning and Tools**
  - All members are expected to be familiar with Godot and how to make a 2D game in Godot
    - an extra half-week as extra time is allocated for any members finding themselves busy with work from other courses or projects
    - this is, really, extra time for the group to get together and come up with a solid foundation for what the puzzles/game is actually gonna look/feel like
- **Week 1.5 - 3 (10/29 - 11/9): Implementation**
  - Following through the planning phase, the group is expected to implement the game during these weeks, and coordinate work/efforts to getting the game to a testable, playable, and debuggable state
- **Week 3 - 4 (11/10 - 11/15): Playable Demo**
  - By the end of Week 4, the team is expected to have a playable demo consisting of at least 2 or 3 levels/puzzles
  - At this stage, it's mainly stress-testing and doing some last-minute debugging

## stretch goals (unachieved)
- procedural map generation (endless mode)
- versus bot
- versus player (with leaderboard) via P2P networking or locally
