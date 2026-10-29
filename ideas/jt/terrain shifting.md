# inspiration: Portal (Valve)

Connecting tiles and game elements via flood fill (Portal-esque)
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
