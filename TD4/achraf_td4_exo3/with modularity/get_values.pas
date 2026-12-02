type
aray = array[0..99] of integer;
procedure get_values(var list : aray; len : integer);
var i : integer;
Begin
for i:=0 to len-1 do
Begin
		  Write('list[', i,'] = ');
      Readln(list[i]);
end;
end;