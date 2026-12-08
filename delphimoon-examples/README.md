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

## Seasons

`seasons` shows the dates and times of the equinoxes and solstices, in chronological order: March equinox, June solstice, September equinox and December solstice. The events are named after their month rather than after the season they start, because seasons are reversed in the southern hemisphere.

```
make seasons
./seasons [first_year [last_year]]
```

Without parameter, the program shows the current year; with one parameter, only that year. The years must be between 1 and 3000, and dates before 1582 are shown in the proleptic Gregorian calendar. The times are given in Terrestrial Time (TT), like the dates of the eclipses. `make seasons-fr` builds the French version.

## Moon information

`mooninfo` shows information about the moon at the present time: local time, universal time, Julian date, dates of the phases of the current lunation and of the next new moon, age of the moon (time since the last new moon) and illuminated fraction of the disc.

The dates of the phases are given in Terrestrial Time (TT), like the dates of the eclipses. The output is in French.

## Sun rise and set

`sunrise` shows the times of sun rise, transit and sun set for the current day, in local time. The location is set in the source (latitude 48.25° N, longitude 6.56° E, in the Vosges, France).

In the Moon unit, the longitude is positive west of Greenwich and negative east of it, so 6.56° E is written `-6.56`.

## Moon rise and set

`moonrise` shows the times of moon rise, transit and moon set for a given day, in local time, at the same location as `sunrise`.

```
make moonrise
./moonrise [yyyy-mm-dd]
```

Without parameter, the program uses the current day. As the moon rises about 50 minutes later every day, there is one day each month without moon rise, one without moon set and one without transit: the program then shows `none`.

The functions *Moon_Rise*, *Moon_Transit* and *Moon_Set* of the Moon unit return 0 when there is no event on the given day, and return an event of the previous day when it happens late in the evening. The program therefore checks the neighbouring days and keeps the event which falls within the requested local day.

The local time offset is the current one: for a date on the other side of a daylight saving time change, the times are shifted by one hour.
