# muz

Musical timing and frequency calculator for the terminal.

```
$ muz bpm 120

BPM: 120
1 beat = 500.0 ms

NOTE        MS          CONTEXT
-----------------------------------------------------
1/1  (bar)  2000.0 ms
1/2         1000.0 ms
1/2d        1500.0 ms
1/2t        666.7 ms    slow / glue
1/4         500.0 ms    slow / glue
1/4d        750.0 ms    slow / glue
1/8         250.0 ms    fast / rhythmic pump
1/8d        375.0 ms    slow / glue
1/8t        166.7 ms    >> sweet spot  tight
1/16        125.0 ms    >> sweet spot  tight
1/16d       187.5 ms    >> sweet spot  tight
1/16t        83.3 ms    fast / rhythmic pump
1/32         62.5 ms    fast / rhythmic pump
```

```
$ muz scale A minor 4

Scale: A minor

NOTE    OCT    FREQ (Hz)   MIDI
------------------------------------
A       4       440.00 Hz  69
B       4       493.88 Hz  71
C       5       523.25 Hz  72
D       5       587.33 Hz  74
E       5       659.25 Hz  76
F       5       698.46 Hz  77
G       5       783.99 Hz  79
```

## Install

### Homebrew

```sh
brew install mstcgalis/tap/muz
```

### Manual

```sh
curl -o /usr/local/bin/muz https://raw.githubusercontent.com/mstcgalis/muz/main/muz
chmod +x /usr/local/bin/muz
```

## Usage

```
muz <command> [args]
```

### `muz bpm <bpm>`

Prints note durations in milliseconds for a given BPM. Highlights the sweet-spot range for musical compressor release times (80–280 ms).

### `muz scale <note> <scale> [octave]`

Prints note names, frequencies (Hz), and MIDI numbers for a scale. Root notes are highlighted. Optionally filter to a single octave (0–8).

**Supported scales:** `major`, `minor`, `dorian`, `phrygian`, `lydian`, `mixolydian`, `locrian`, `harmonic-minor`, `melodic-minor`, `pentatonic`, `minor-pentatonic`, `blues`, `whole-tone`, `diminished`, `chromatic`

## Requirements

- zsh
- `bc` (included on macOS)

## License

MIT
