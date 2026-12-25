# Under the hood

## Rebuilding the disks

The disks are not distributed. With yours in the root as `bttf_1.dsk` (sha1 `b5c0612860f6f0f3bcf3d515384c6f45c4d35e3a`) and `bttf_2.dsk` (sha1 `4ac31fa584e18754941fb6369e7e1acd24085c4c`):

    make comprueba    # the sha256 of the two dumps
    make              # the listings, the two disks put together byte for byte and the checks
    make test         # the tests (the ones on the game need gcc and the ROMs of a Japanese MSX2)
    make web          # the pages, with Jekyll

The listings, the names and the comments are in Spanish.

The second disk going around (sha1 `cae6007bbcd20ccd98221045776c844768407b83`) has [one sector read wrongly](SECRETS-AND-BUGS.html). If yours is that one, mend it first:

    python3 tools/arregla.py bttf_2.dsk

## The figures of the machine code

| | |
|---|---|
| bytes | 334 |
| of which, code | 296 |
| and data, named | 38 |
| unidentified bytes | 0 |
| instructions | 169 |
| commented instructions | 88 (52.1%) |
| routines and labels | 11 |

It does two things: paint the pictures and look at the lock. Everything else is BASIC.

## The checks

- A program of ours goes through **every possible game**: 312,799 situations.
- **91 games played with the keys** go through the 526 different answers the game gives.
- In them, **7,771 screens** painted from the disks: 0 pixels of difference.
- Saving and loading again, on the 23 scenes that let you.

We do not emulate the disk drive in full: the seconds a picture takes to come up, about 2.7, are approximate.

## The memory

| Address | What is there |
|---|---|
| 0xDB00 | the routine that paints the pictures |
| 0xDC11 | fourteen numbers of the game, to pass them from one program to another |
| 0xDC1F | the twelve things in the luggage |
| 0xDC20 | the lock. Once open, the luggage is written on top |
