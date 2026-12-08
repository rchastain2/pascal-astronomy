
program Eclipses;

{ Date of solar eclipses }

uses
  SysUtils,
  Moon; { https://github.com/wp-xyz/delphimoon }

const
  CSolarEclipse = TRUE; { Uniquement les éclipses solaires }
  CDefaultLastYear = 2099;

{$IFDEF FRENCH}
const
  CEclipseName: array[TEclipse] of string = (
    { none          } '',
    { partial       } 'partielle',
    { noncentral    } 'non centrale',
    { circular      } 'annulaire',
    { circulartotal } 'hybride',
    { total         } 'totale',
    { halfshadow    } 'pénombrale'
  );
  CDateFormat = 'dd"/"mm"/"yyyy hh:nn "TT"';
  CInvalidYear = 'Année invalide : ';
  CInvalidRange = 'L''année de début est postérieure à l''année de fin';
{$ELSE}
const
  CEclipseName: array[TEclipse] of string = (
    { none          } '',
    { partial       } 'partial',
    { noncentral    } 'non-central',
    { circular      } 'annular',
    { circulartotal } 'hybrid',
    { total         } 'total',
    { halfshadow    } 'penumbral'
  );
  CDateFormat = 'dd"-"mm"-"yyyy hh:nn "TT"';
  CInvalidYear = 'Invalid year: ';
  CInvalidRange = 'First year is after last year';
{$ENDIF}

function YearParam(AIndex, ADefault: integer): integer;
begin
  if ParamCount < AIndex then
    Exit(ADefault);
  result := StrToIntDef(ParamStr(AIndex), 0);
  if (result < 1) or (result > 9998) then
  begin
    WriteLn(ErrOutput, CInvalidYear, ParamStr(AIndex));
    Halt(1);
  end;
end;

var
  firstYear, lastYear: integer;
  toDate, dt: TDateTime;
  ecl: TEclipse;

begin
  firstYear := YearParam(1, CurrentYear);
  lastYear  := YearParam(2, CDefaultLastYear);
  if firstYear > lastYear then
  begin
    WriteLn(ErrOutput, CInvalidRange);
    Halt(1);
  end;

  dt     := EncodeDate(firstYear, 1, 1);
  toDate := EncodeDate(lastYear + 1, 1, 1);

  ecl := NextEclipse(dt, CSolarEclipse);
  while dt < toDate do
  begin
    WriteLn(FormatDateTime(CDateFormat, dt), ' ', CEclipseName[ecl]);
    dt := dt + 1;
    ecl := NextEclipse(dt, CSolarEclipse);
  end;
end.
