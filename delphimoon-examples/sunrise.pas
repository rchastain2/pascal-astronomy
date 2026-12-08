
program SunRise;

(* https://forum.lazarus.freepascal.org/index.php/topic,47882.msg343901.html#msg343901 *)

uses
  SysUtils, Moon;

const
  lat = 48.25;
  lon = -6.56; { 6.56° est : dans l'unité Moon, la longitude est positive à l'ouest de Greenwich et négative à l'est }

function UTToLocal(ADateTime: TDateTime): TDateTime;
begin
  result := ADateTime - GetLocalTimeOffset / (60 * 24);
end;

var
  dt: TDateTime;

begin
  dt := Date;
  WriteLn('Local time:');
  WriteLn('   Sun rise: ', FormatDateTime('yyyy-mm-dd hh:nn:ss', UTToLocal(Sun_Rise(dt, lat, lon))));
  WriteLn('Sun transit: ', FormatDateTime('yyyy-mm-dd hh:nn:ss', UTToLocal(Sun_Transit(dt, lat, lon))));
  WriteLn('    Sun set: ', FormatDateTime('yyyy-mm-dd hh:nn:ss', UTToLocal(Sun_Set(dt, lat, lon))));
end.
