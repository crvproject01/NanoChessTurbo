# ♟️ NanoChessTurbo

A fast and lightweight UCI-compatible chess engine written in C++.

## Features

- **UCI Protocol** — fully compatible with any UCI-compliant chess GUI (Arena, Cutechess, Lucas Chess, etc.)
- **Bitboard representation** — uses 64-bit integers for fast board manipulation
- **Alpha-Beta search** with iterative deepening
- **Quiescence search** — avoids the horizon effect on captures
- **Transposition Table** — 1M entry hash table using Zobrist hashing
- **Killer moves** and **History heuristic** for improved move ordering
- **FEN parsing** — supports arbitrary positions via `position fen ...`
- **Time management** — supports `wtime`/`btime`/`movetime`/`movestogo`

## Build

Requires a C++11 or later compiler.

### Linux / macOS

```bash
g++ -O3 -o NanoChessTurbo NanoChessTurbo.cpp
```

### Windows (MinGW)

```bash
g++ -O3 -o NanoChessTurbo.exe NanoChessTurbo.cpp
```

## Usage

NanoChessTurbo speaks the **UCI** (Universal Chess Interface) protocol. Launch it from any compatible GUI, or test it manually via terminal:

```
uci
isready
position startpos moves e2e4 e7e5
go depth 10
```

### UCI Options

| Option | Type | Default | Range | Description |
|--------|------|---------|-------|-------------|
| `Depth` | spin | 10 | 1–30 | Default search depth |
| `Hash`  | spin | 64 | 1–1024 | Hash table size (MB, placeholder) |

## Search Architecture

```
iterativeDeepening()
  └─ alphaBeta()          (negamax + alpha-beta pruning)
       └─ quiescence()    (captures only, max depth 6)
```

Move ordering priority:
1. Hash move (from Transposition Table)
2. Captures (ordered by MVV-LVA)
3. Killer moves
4. History heuristic scores
5. Quiet moves

## Evaluation

The static evaluation includes:
- **Material** — standard piece values (P=100, N=320, B=330, R=500, Q=900)
- **King safety** — castling bonus/penalty
- **Center control** — pawn presence on central squares
- **Passed pawns** — bonus for advanced pawns

## License

MIT License — see [LICENSE](LICENSE) for details.

## Author

CrvProject
"# NanoChessTurbo" 
