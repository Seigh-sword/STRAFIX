# STRAFIX

A super dangerous terminal game for Linux x86_64 written in pure NASM assembly.

## WARNING

This game is **dangerous**. If you lose, `lose.sh` would execute. However, **the dangerous feature is currently DISABLED** in this repository. See the Safety section below.

## Building

Requires: `nasm`, `build-essential` (gcc, ld)

```bash
make
```

This produces `bin/strafix` - a Linux x86_64 ELF binary.

## Playing

```bash
make run
# or
./bin/strafix
```

### The Game

- You get 3 lives
- Each run generates a **unique secret phrase** using CPU state (rdtsc + CPUID)
- The secret is **never stored in the binary** - it is computed at runtime
- If you lose all 3 lives... STRAFIX activates

### Why it's "super duper hard"

1. **Linux x86_64 only** - Uses Linux syscalls directly (sys_write, sys_read, sys_exit)
2. **No portable libraries** - Pure assembly, no libc
3. **Runtime-generated secrets** - The password changes every execution based on CPU timestamp
4. **CPU-dependent** - Uses `rdtsc` and `cpuid` for entropy, making reverse engineering harder
5. **No stored key** - You cannot extract the secret from the binary

## How to Win

You need to reverse-engineer the `compute_secret` function and predict the CPU state at runtime, or use a debugger to read the secret from memory while the game is running.

Good luck.

## Safety

The `lose.sh` feature that would execute on death is **commented out** in the source. The assembly calls `lose_game`, but that function is empty. You can verify this in `src/game.asm` - the dangerous call is present but `lose_game` does nothing.

## GitHub Actions

This repo includes `.github/workflows/play.yml` that:
1. Builds the game on every push/PR
2. Verifies the binary is a valid Linux x86_64 ELF
3. Runs the game (with timeout for safety)

## License

MIT
