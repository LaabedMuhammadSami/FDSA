Program td4_exo3_bubble;
Var
  list : Array[0..99] Of Integer;
  i, temp, list_length : Integer;
  sorted : Boolean;
Begin
  Write('list length : ');
  Readln(list_length);
  For i := 0 To list_length-1 Do
    Begin
      Write('list[', i,'] = ');
      Readln(list[i]);
    End;
  sorted := False;
  While (sorted = False) Do
    Begin
      sorted := True;
      For i := 0 To list_length-2 Do
        Begin
          If list[i] > list[i+1] Then
            Begin
              temp := list[i];
              list[i] := list[i+1];
              list[i+1] := temp;
              sorted := False;
            End;
        End;
    End;
  For i := 0 To list_length-1 Do
    Begin
      Writeln(list[i]);
    End;
  Readln;
End.
