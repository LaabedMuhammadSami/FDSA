

Procedure bubble_sort(Var list : aray ; len : Integer);
Var
  i, temp : Integer;
  sorted : Boolean;
Begin
  sorted := False;
  While (sorted = False) Do
    Begin
      sorted := True;
      For i := 0 To len-2 Do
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
End;
