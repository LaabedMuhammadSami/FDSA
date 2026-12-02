
Function f2(NB : Integer): Integer;
Var
  temp, desc: Integer;
  d: Integer;
Begin
  desc := 0;
  For d := 9 Downto 0 Do
    Begin
      temp := NB;
      While temp > 0 Do
        Begin
          If temp Mod 10 = d Then
            desc := desc * 10 + d;
          temp := temp Div 10;
        End;
    End;
  Writeln('Descending order: ', desc);
  f2 := 0;
End;
