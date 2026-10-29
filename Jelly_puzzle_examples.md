# Jelly Puzzle Examples

## Legend

| Symbol | Meaning |
|--------|---------|
| `*` | Player (also counts as a `1`) |
| `0` | Free space that can be moved into |
| `1` | The "jelly" (the player's head) |
| `2` | Wall |
| `G` | Goal (a `0` cell if not filled) |

**To win the level, all goal cells must be set to `1`.**

### Rules

- Every time the player moves, flood fill is called to check for connected `1` cells, which are added to the group that moves with the player head.
- Any piece of the group that would hit a wall stays in place, so it can be disconnected from the player and left behind.
- A valid move requires that the player head is able to move.
- Each move produces a board state that can be recalled with an undo button.

---

## Example 1

Starting board:

```
2 2 2 2 2 2 2 2
2 * 0 0 0 0 0 2
2 0 2 1 G 2 0 2
2 0 2 2 2 2 0 2
2 0 0 0 0 0 0 2
2 0 0 0 0 0 G 2
2 2 2 2 2 2 2 2
```

### Step 1: Move right two

```
2 2 2 2 2 2 2 2
2 0 0 * 0 0 0 2
2 0 2 1 G 2 0 2
2 0 2 2 2 2 0 2
2 0 0 0 0 0 0 2
2 0 0 0 0 0 G 2
2 2 2 2 2 2 2 2
```

Every time the player moves, flood fill is called to check whether any connected cells are `1`, and those cells are added to the group that moves with the player head.

### Step 2: Move right again

This moves the other `1` into the goal cell.

```
2 2 2 2 2 2 2 2
2 0 0 0 * 0 0 2
2 0 2 0 1 2 0 2
2 0 2 2 2 2 0 2
2 0 0 0 0 0 0 2
2 0 0 0 0 0 G 2
2 2 2 2 2 2 2 2
```

### Step 3: Move right once more

On the next move to the right, when the other `1` tries to move with the player it hits a wall and stays in the same position. The player disconnects and leaves that `1` in the goal cell.

```
2 2 2 2 2 2 2 2
2 0 0 0 0 * 0 2
2 0 2 0 1 2 0 2
2 0 2 2 2 2 0 2
2 0 0 0 0 0 0 2
2 0 0 0 0 0 G 2
2 2 2 2 2 2 2 2
```

### Finish

The player is now free to move right one and then all the way down to the remaining goal, finishing the level.

---

## Example 2

Starting board:

```
2 2 2 2 2 2 2 2
2 * 0 0 0 0 1 2
2 0 0 0 0 0 0 2
2 0 0 G G 0 0 2
2 0 0 G G 0 0 2
2 1 0 0 0 0 1 2
2 2 2 2 2 2 2 2
```

The goal is the 2x2 block in the middle.

### Step 1: Move right to pick up the first `1`

```
2 2 2 2 2 2 2 2
2 0 0 0 0 * 1 2
2 0 0 0 0 0 0 2
2 0 0 G G 0 0 2
2 0 0 G G 0 0 2
2 1 0 0 0 0 1 2
2 2 2 2 2 2 2 2
```

### Step 2: Move down to pick up the bottom right `1`

```
2 2 2 2 2 2 2 2
2 * 0 0 0 0 1 2
2 0 0 0 0 0 0 2
2 0 0 G G 0 0 2
2 0 0 G G * 1 2
2 1 0 0 0 0 1 2
2 2 2 2 2 2 2 2
```

### Step 3: Move down again

If we move down from the previous position, the board becomes:

```
2 2 2 2 2 2 2 2
2 * 0 0 0 0 1 2
2 0 0 0 0 0 0 2
2 0 0 G G 0 0 2
2 0 0 G G 0 1 2
2 1 0 0 0 * 1 2
2 2 2 2 2 2 2 2
```

Since the two `1`s to the right of the `*` would hit a wall if we continued from here, we can instead move this shape up one and four to the left.

```
2 2 2 2 2 2 2 2
2 0 0 0 0 0 1 2
2 0 0 0 0 0 0 2
2 0 1 G G 0 0 2
2 * 1 G G 0 0 2
2 1 0 0 0 0 0 2
2 2 2 2 2 2 2 2
```

When flood fill is called here, the shape looks like this:

```
  1
* 1
1
```

We can still mesh this into the required shape by moving up. In this case we would not be able to move down, because a valid move requires that the player head is able to move.

```
2 2 2 2 2 2 2 2
2 0 1 0 0 0 1 2
2 * 1 0 0 0 0 2
2 1 0 G G 0 0 2
2 0 0 G G 0 0 2
2 0 0 0 0 0 0 2
2 2 2 2 2 2 2 2
```

### Step 4: Move up again

On the next move up, the `1`s touching a wall have nowhere to go, so only the `*` and the `1` on the left move up.

```
2 2 2 2 2 2 2 2
2 * 1 0 0 0 1 2
2 1 1 0 0 0 0 2
2 0 0 G G 0 0 2
2 0 0 G G 0 0 2
2 0 0 0 0 0 0 2
2 2 2 2 2 2 2 2
```

### Finish

Now we can simply move this shape onto the goal with two right moves and two down moves.

```
2 2 2 2 2 2 2 2
2 0 0 0 0 0 1 2
2 0 0 0 0 0 0 2
2 0 0 * 1 0 0 2
2 0 0 1 1 0 0 2
2 0 0 0 0 0 0 2
2 2 2 2 2 2 2 2
```
