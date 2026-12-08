
program Seasons;

uses
  SysUtils,
  Moon;

const
  CMinYear = 1;
  CMaxYear = 3000;
  CSeasonOrder: array[0..3] of TSeason = (Spring, Summer, Autumn, Winter);

{$IFDEF FRENCH}
const
  CEventName: array[TSeason] of string = (
    'solstice de décembre',
    'équinoxe de mars',
    'solstice de juin',
    'équinoxe de septembre'
  );
  CDateFormat = 'dd"/"mm"/"yyyy hh:nn "TT"';
  CInvalidYear = 'Année invalide (%d à %d) : %s';
  CInvalidRange = 'L''année de début est postérieure à l''année de fin';
{$ELSE}
const
  CEventName: array[TSeason] of string = (
    'December solstice',
    'March equinox',
    'June solstice',
    'September equinox'
  );
  CDateFormat = 'dd"-"mm"-"yyyy hh:nn "TT"';
  CInvalidYear = 'Invalid year (%d to %d): %s';
  CInvalidRange = 'First year is after last year';
{$ENDIF}

function YearParam(AIndex, ADefault: integer): integer;
begin
  if ParamCount < AIndex then
    Exit(ADefault);
  result := StrToIntDef(ParamStr(AIndex), 0);
  if (result < CMinYear) or (result > CMaxYear) then
  begin
    WriteLn(ErrOutput, Format(CInvalidYear, [CMinYear, CMaxYear, ParamStr(AIndex)]));
    Halt(1);
  end;
end;

var
  firstYear, lastYear, year: integer;
  season: TSeason;

begin
  firstYear := YearParam(1, CurrentYear);
  lastYear  := YearParam(2, firstYear);
  if firstYear > lastYear then
  begin
    WriteLn(ErrOutput, CInvalidRange);
    Halt(1);
  end;

  for year := firstYear to lastYear do
    for season in CSeasonOrder do
      WriteLn(FormatDateTime(CDateFormat, StartSeason(year, season)), ' ', CEventName[season]);
end.
