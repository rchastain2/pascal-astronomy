
## NextEclipse

Calculates the next eclipse.

```pascal
function NextEclipse(var date:TDateTime; sun:boolean):TEclipse;
```

Calculates the first eclipse at or after the given date. The parameter *sun* must
be set to *true* for a solar eclipse, and *false* for a lunar eclipse. It
returns the date and time of the eclipse in the *date* parameter, and the
type of the eclipse as the function result.

The returned time is the instant of greatest eclipse, computed for the centre
of the Earth, not for a given place. For a solar eclipse, it is the instant
when the axis of the Moon's shadow passes closest to the centre of the Earth.

The returned time is expressed in Terrestrial Time (TT, also called Dynamical
Time), not in Universal Time (UT). To get UT, subtract ΔT = TT − UT, which is
about 69 seconds in 2026. The function *DynamicTimeDifference* of the unit
returns ΔT in seconds, but its extrapolation overestimates it for recent years
(about 103 seconds in 2026).
