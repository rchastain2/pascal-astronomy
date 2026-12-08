
program MoonInfo;

uses
  SysUtils,
  Moon; { https://github.com/wp-xyz/delphimoon }

function MyDateTimeToStr(ADateTime: TDateTime): string;
begin
  result := FormatDateTime('dd/mm/yyyy hh:nn', ADateTime);
end;

function MyTTToStr(ADateTime: TDateTime): string;
begin
  result := MyDateTimeToStr(ADateTime) + ' TT';
end;

var
  LNow: TDateTime;
  LPhase: TDateTime;
  LAge: extended;
  LHour, LMinute, LSecond, LMSecond: word;
  LBias: integer;
  LCurrPhase: extended;
  
begin
  DefaultFormatSettings.DateSeparator := '/';
  
  LBias :=  GetLocalTimeOffset;
  
  LNow := Now;
  WriteLn('Heure locale           : ', MyDateTimeToStr(LNow));
  
  LNow := LNow + LBias / (60 * 24);
  WriteLn('Heure universelle      : ', MyDateTimeToStr(LNow));
  
  WriteLn('Jour julien            : ', Format('%.3f', [Julian_Date(LNow)]));
  
  LPhase := Last_Phase(LNow, Newmoon);
  WriteLn('Nouvelle lune          : ', MyTTToStr(LPhase));
  WriteLn('Premier quartier       : ', MyTTToStr(Next_Phase(LPhase, FirstQuarter)));
  WriteLn('Pleine lune            : ', MyTTToStr(Next_Phase(LPhase, FullMoon)));
  WriteLn('Dernier quartier       : ', MyTTToStr(Next_Phase(LPhase, LastQuarter)));
  WriteLn('Nouvelle lune suivante : ', MyTTToStr(Next_Phase(LNow, NewMoon)));

  LAge := AgeOfMoon(LNow);
  DecodeTime(LAge, LHour, LMinute, LSecond, LMSecond);
  WriteLn('Âge de la lune         : ', Format('%d jours, %d heures, %d minutes', [Trunc(LAge), LHour, LMinute]));
  
  LCurrPhase := Current_Phase(LNow);
  WriteLn(Format('Illumination           : %d %%', [Round(LCurrPhase * 100)]));
end.
