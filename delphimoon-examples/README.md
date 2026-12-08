# DelphiMoon examples

Programs using [Moon](https://github.com/wp-xyz/delphimoon) unit.

## Eclipses

Date of solar eclipses. The program was used to create these tables: [French](eclipses-solaires-2026-2099.txt), [English](solar-eclipses-2026-2099.txt).

Each line gives the date and time of the greatest eclipse, and the type of the eclipse.

- The time is geocentric: it is the instant when the axis of the Moon's shadow passes closest to the centre of the Earth. It is the same for the whole Earth, and it is not the local time of the eclipse at a given place, where the eclipse may occur several hours earlier or later, or not be visible at all.
- The time is given in Terrestrial Time (TT), not in Universal Time (UT). The difference ΔT = TT − UT is about 69 seconds in 2026, and cannot be predicted exactly for the future.
- The calculation follows Jean Meeus, *Astronomical Algorithms*, chapter "Eclipses".

### Usage

```
make eclipses
./eclipses [first_year [last_year]]
```

The default period runs from the current year to 2099. `make eclipses-fr` builds the French version, and `make tables` creates both tables (the period is set by `FIRST_YEAR` and `LAST_YEAR` in the Makefile).
