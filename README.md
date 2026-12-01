# euler-COBOL

Project Euler problems solved in COBOL.

## Prerequisites

Install GnuCOBOL so that `cobc` is available on your `PATH`. For example:

- macOS: `brew install gnucobol`
- Debian/Ubuntu: `sudo apt install gnucobol`

## Build and test

Build the Problem 1 program:

```sh
make build
```

Run the executable test suite, which builds the program if needed and checks
that the sum of multiples of 3 or 5 below 1000 is `233168`:

```sh
make test
```

The test can also be run directly with `./tests/test_euler_p1.sh`. The compiled
program is written to `build/euler_p1`; remove it with `make clean`.
