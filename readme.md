# The Specious Flash

The scope says you pressed first. Do you agree?

This BRD2705A experiment always turns LED0 on after BTN0 is pressed. It presents a run of delayed flashes followed by an unexpectedly early flash to demonstrate how adaptation can change the order a person reports.

ELI5: Your brain gets used to the light coming on a little late. When it suddenly comes on sooner than expected, it can feel like it flashed before you pressed, even though the board always waits for the press.

This project was generated from **Platform → Simple Button Bare-metal** for **BRD2705A (EFR32ZG28)** with **Simplicity SDK 2026.6.1**, **VS Code (GCC)**, and linked SDK libraries with copied project sources. It reuses the generated BTN0 and LED0 instances:

- BTN0: PC00, active low, interrupt mode
- LED0: PC09, active high

The super loop remains in EM0. BTN0 on BRD2705A cannot wake the device from EM2, and the awake loop services the pulse deadlines directly.

## Timing

Only accepted presses count. After every pulse, BTN0 must be released continuously for about 15 ms before another press can be accepted. Bounce, held presses, and presses during a delay or pulse are ignored.

The run starts with 20 adaptation presses. The next press is the first probe. After each of the first two probes, the press timestamp selects an unpredictable run of 5–12 more adaptation presses before the next probe. After the third probe pulse ends, LED0 stays off until reset. Depending on the two selected adaptation runs, the experiment ends after 33–47 accepted presses.

| Phase | Number of accepted presses | BTN0 falling → LED0 rising | LED0 high time |
|---|---:|---:|---:|
| Initial adaptation | 20 | 100 ms | 20 ms |
| First probe | 1 | 1 ms | 20 ms |
| Top-up adaptation | 5–12 | 100 ms | 20 ms |
| Second probe | 1 | 1 ms | 20 ms |
| Top-up adaptation | 5–12 | 100 ms | 20 ms |
| Third probe | 1 | 1 ms | 20 ms |

Sleeptimer conversions round to hardware ticks, so scope measurements include that tick resolution plus small interrupt, loop, and GPIO latency.

## Build and flash

Use the existing generated CMake workflow; do not regenerate the project or copy the SDK.

```sh
cd cmake_gcc
cmake --workflow --preset project
```

The build writes the flash image under `cmake_gcc/build/base/`. Connect the BRD2705A through its debug USB port, then program `the-specious-flash.s37` with the Silicon Labs VS Code tooling, Simplicity Studio Flash Programmer, or an already-installed Simplicity Commander:

```sh
commander flash build/base/the-specious-flash.s37
```

Reset the board after programming. LED0 should be off while the experiment waits for a valid press.

## Operator card

1. Reset the board. Look at LED0, keep the pressing hand out of sight, and do not count trials.
2. Tap BTN0 at a loose rhythm of roughly once per second, fully releasing it each time. Avoid a strict metronome.
3. Each time a flash seems unexpectedly early, immediately answer: **“Which came first, the press or the flash?”** Record the answer before continuing.
4. Continue until LED0 stops responding. There are three early probes; reset the board to run the demonstration again.

Headphones or steady background noise can keep the button click from becoming an extra timing cue. The firmware always waits for BTN0's falling edge before scheduling a flash; the surprise probes are 1 ms after that edge, never before it.

This is a subjective demonstration, not a diagnostic test.

## Oscilloscope check

PC00 and PC09 are not routed to the board's 20 breakout pads. On BRD2705A A02, use fine probes on these signal nodes:

- CH1: the BUTTON0/PC00 side of SW100, on the same net as R140 and C142; trigger on the falling edge.
- CH2: LED100 pin 1, the LED0/PC09 signal; measure its rising and falling edges.
- Ground: either breakout pad labeled GND.

Confirm one pulse per accepted press and a 20 ms PC09 high pulse. The first 20 delays must be 100 ms, followed by a 1 ms probe. Each later 1 ms probe must follow 5–12 more 100 ms adaptation presses. There must be three probes total, after which further presses produce no pulse until reset. Hold BTN0 through a pulse to confirm it does not retrigger. Take care not to bridge adjacent surface-mount pads with a probe tip.

## Porting

For another EFR32 board, generate that board's Simple Button and Simple LED instances and use those instances rather than duplicating raw GPIO setup. Verify the pins, polarities, interrupt and wake behavior, Sleeptimer resolution, press-to-flash delays, and pulse width on the actual hardware.

## Name and experiment credit

The title riffs on the “specious present,” a term William James credits to E. R. Clay in chapter XV, “The Perception of Time,” of *The Principles of Psychology* (1890).

Chess Stetson, Xu Cui, P. Read Montague, and David M. Eagleman reported the original motor-sensory recalibration experiment in “Motor-sensory recalibration leads to an illusory reversal of action and sensation” (2006). This project is a simplified demo inspired by that work, not a replication.

## References

- [William James, *The Principles of Psychology* (1890), chapter XV](https://psychclassics.yorku.ca/James/Principles/prin15.htm)
- [Stetson, Cui, Montague, and Eagleman, *Neuron* 51(5), 2006](https://pubmed.ncbi.nlm.nih.gov/16950162/)
- [Silicon Labs UG559: xG28 Explorer Kit User's Guide](https://www.silabs.com/documents/public/user-guides/ug559-xg28-ek2705a.pdf#page=8)
- [Silicon Labs BRD2705A A02 schematic](https://www.silabs.com/documents/public/schematic-files/BRD2705A-A02-schematic.pdf#page=2)
