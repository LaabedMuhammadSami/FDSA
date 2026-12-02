procedure write_array(var list : aray ; len : integer);
var i : integer;
Begin

							  For i := 0 To len-1 Do
    Begin
      Writeln(list[i]);
    End;
  Readln;
	
end;