# 2D-puzzler
CS303 final project: 2D puzzler game

Thinking of using flood fill algorithm

# Flood fill alg
- think paint bucket fill tool in MSPaint, Krita, Photoshop, GIMP, etc.
# Current Ideas
1. Connecting tiles and game elements via flood fill (Portal-esque)
   - Certain stage elements exist, along w corresponding switches
   - a 'paintable path' (highlighted) will be subject to the algo
   - limit to how many active paths one can have at once (2, like portal, maybe)
      - a live wire can be connected via 'blue paint' (water) to a switch to open the goal
      - a completely black room can be 'painted white' to illuminate it
        - room elements only exist under either condition
        - i.e. white room can contain switches not viewable in black room
          - black room contains paths unavailable in white room
      - different paths can overlap with another to solve puzzles (portal-esque)
        - i.e. a bridge between a gap can be painted and blue can be painted over the bridge to conduct a live wire's power source over
    - spawn in with x|y paint or with paint buckets available|only reachable in certain areas|under certain conditions
2. Player is the flood fill alg
   - Movement of the player paints certain tiles, up to a wall|up to a certain range
     - if 'up to a certain range' is chosen, then any coloured tiles existent within that range will be flipped to uncoloured tiles
     - if it's up to a certain range, enable teleportation-based movement
   - player cannot reenter painted areas or it will be counted as an automatic loss
   - goal is unlocked via either fulfilling certain colour reqs|painting the entire map
3. Player grows based on movement
   - movement limit-based puzzler
   - every move makes player grow $x^2$ pixels larger
   - eventually will be unable to fit into goal|certain crevices or paths
   - certain puzzles require you to be larger to solve it
   - pickups exist to shrink
   - dijkstra's

# Authors: Jingtao Li, Isaac Deshon, Samuel Grad, Jenna Reiter

# Reqs
Godot ver 4.7.2 (updated via Steam)

GitHub Desktop or github CLI thru terminal of choice (probably WSL)

> # Please don't commit directly to main, unless you're updating the README via the site
> # Make a branch before pushing your changes

# index
- [initial setup details](#initial-setup-design-details-and-decisions-made-category-to-be-deleted-later)
- [Schedule](#per-writeup)
  - [milestones](#milestones)
  - [stretch goals](#stretch-goals)

# initial setup design details and decisions made (category to be deleted later)
Nothing is currently yet implemented
- Assets contain all art assets which would be added last
- viewport/window is set to 1280x720 (this is mutable for the future)
- Scenes:
  - Main.tscn
    - contains player.tscn, map.tscn, and 2Dcamera
    - this essentially bundles everything together to make it more portable for moving everything to different tilesets/maps
    - 2Dcamera is initialized (but not yet set) under this node to be set as a top-down view of the entire map + player
      - this can be mutated later, should we decide we'd like for the camera to follow the player instead
  - Player
    - player (initialized as Area2D Node)
      - the Node type can be swapped out in favour of CharacterBody2D or Node2D should we need to
      - Why Area2D Node:
        - more general
        - supports detection of objects overlapping with itself (i.e. the goal)
        - for coding grid-based movement
      - Disadvantages of Area2D 
        - wall collision detection can be coded in
      - Advantages of CharacterBody2D:
        - more free movement with methods `move_and_slide()` and `move_and_collide()`
        - automatic wall collision detection
        - can work with physics-based movement
      - Disadvantage of CharacterBody2D:
        - for grid-based movement, if the goal was a solid object, the Node will collide with the object without entering it
        - grid-snapping needs to be implemented
        - no built-in overlap signal
      - Advantages of Node2D
        - more control
        - flexibility from having more control
      - Disadvantages of Node2D
        - *very* generalized
        - all of the above needs to be manually implemented
    - collision (CollisionShape2D)
      - self-explanatory
    - AnimatedSprite2D (AnimatedSprite2D)
      - also self-explanatory; can later be swapped out for normal Sprite2D if we're not planning on animations
  - Map
    - floor (tilemaplayer)
    - wall (tilemaplayer): will be set to be collided with
    - objects (Node2D) (examples, not actually in project file)
      - goal (Area2D)
      - pickups (Area2D)
      - pressure plates (Area2D)

# per writeup:
## Milestones
- **Week 1 - 1.5 (10/19 - 10/28): Planning and Tools**
  - All members are expected to be familiar with Godot and how to make a 2D game in Godot
    - an extra half-week as extra time is allocated for any members finding themselves busy with work from other courses or projects
    - this is, really, extra time for the group to get together and come up with a solid foundation for what the puzzles/game is actually gonna look/feel like
- **Week 1.5 - 3 (10/29 - 11/9): Implementation**
  - Following through the planning phase, the group is expected to implement the game during these weeks, and coordinate work/efforts to getting the game to a testable, playable, and debuggable state
- **Week 3 - 4 (11/10 - 11/15): Playable Demo**
  - By the end of Week 4, the team is expected to have a playable demo consisting of at least 2 or 3 levels/puzzles
  - At this stage, it's mainly stress-testing and doing some last-minute debugging
- **Week 5 (11/15 - 11/22): Additional content**
  - If all goes according to schedule, this week is allocated for leveraging our existing backend to add more levels and implement our stretch goals.
## stretch goals
- procedural map generation (endless mode)
- versus bot
- versus player (with leaderboard) via P2P networking or locally
