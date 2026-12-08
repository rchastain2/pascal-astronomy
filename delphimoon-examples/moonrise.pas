
program MoonRise;

uses
  SysUtils, Moon;

const
  lat = 48.25;
  lon = -6.56;

type
  TMoonEvent = function(date: TDateTime; latitude, longitude: extended): TDateTime;

function LocalOffset: TDateTime;
begin
  result := GetLocalTimeOffset / (60 * 24);
end;

function FindEvent(AEvent: TMoonEvent; AFrom, ATo: TDateTime; out AResult: TDateTime): boolean;
var
  LDay: integer;
  LTime: TDateTime;
begin
  for LDay := Trunc(AFrom) - 1 to Trunc(ATo) + 1 do
  begin
    try
      LTime := AEvent(LDay, lat, lon);
    except
      on E_NoRiseSet do
        Continue;
    end;
    if (LTime >= AFrom) and (LTime < ATo) then
    begin
      AResult := LTime;
      Exit(TRUE);
    end;
  end;
  result := FALSE;
end;

function EventToStr(AEvent: TMoonEvent; AFrom, ATo: TDateTime): string;
var
  LTime: TDateTime;
begin
  if FindEvent(AEvent, AFrom, ATo, LTime) then
    result := FormatDateTime('yyyy-mm-dd hh:nn:ss', LTime - LocalOffset)
  else
    result := 'none';
end;

function DateParam: TDateTime;
var
  LSettings: TFormatSettings;
begin
  if ParamCount < 1 then
    Exit(Date);
  LSettings := DefaultFormatSettings;
  LSettings.DateSeparator := '-';
  LSettings.ShortDateFormat := 'yyyy-mm-dd';
  if not TryStrToDate(ParamStr(1), result, LSettings) then
  begin
    WriteLn(ErrOutput, 'Invalid date (yyyy-mm-dd): ', ParamStr(1));
    Halt(1);
  end;
end;

var
  dt, fromUT, toUT: TDateTime;

begin
  dt := DateParam;
  fromUT := dt + LocalOffset;
  toUT := fromUT + 1;
  WriteLn('Local time:');
  WriteLn('   Moon rise: ', EventToStr(@Moon_Rise, fromUT, toUT));
  WriteLn('Moon transit: ', EventToStr(@Moon_Transit, fromUT, toUT));
  WriteLn('    Moon set: ', EventToStr(@Moon_Set, fromUT, toUT));
end.
