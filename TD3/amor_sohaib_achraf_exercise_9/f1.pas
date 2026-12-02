

Function f1(NB : Integer): Integer;
Var
  temp, asc : Integer;
  d: Integer;
Begin
  NB := Abs(NB);
  asc := 0;
  For d := 0 To 9 Do
    Begin
      temp := NB;
      While temp > 0 Do
        Begin
          If temp Mod 10 = d Then
            asc := asc * 10 + d;
          temp := temp Div 10;
        End;
    End;
  Writeln('Ascending order:  ', asc);
  f1 := 0;
End;
