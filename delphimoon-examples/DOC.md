
# DelphiMoon documentation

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

## TEclipse
 
```objectpascal
type TEclipse = (none, partial, noncentral, circular, circulartotal, total, halfshadow);
```

Different kinds of solar and lunar eclipses possible.

| Value         | Meaning |
| ------------- | ------- |
| none          | No eclipse at all. |
| partial       | Solar eclipses only. Partial eclipse, just a segment of the sun is obscured. This happens when the center of the moon disc and the sun disc don't meet. |
| noncentral    | Solar eclipses only. A total or annular eclipse whose shadow axis misses the earth, so only the polar regions get into the shadow. The unit does not tell whether the eclipse is total or annular. |
| circular      | Solar eclipses only. Because of a different size of the discs there remains an illuminated ring around the shadowed part of the sun. Also called annular eclipse. |
| circulartotal | Solar eclipses only. An eclipse which is total on part of the ground track, and circular on another part. Also called hybrid eclipse. |
| total         | For a solar eclipse, a total eclipse. For a lunar eclipse, the moon enters the umbra (full shadow) of the earth, totally or partially: the unit does not distinguish partial lunar eclipses from total ones. |
| halfshadow    | Lunar eclipses only. The moon passes too far from the axis of the earth's shadow to enter the umbra, and is only hit by the penumbra (half shadow). Also called penumbral eclipse. |
