Program td4_exo3_bubble;
{$i get_values.pas}
{$i write_array.pas}
{$i bubble_sort.pas}
Var
  list : aray;
  i, temp, list_length : Integer;
  sorted : Boolean;
Begin
  Write('list length : ');
  Readln(list_length);
  get_values(list, list_length);
  bubble_sort(list, list_length);
  write_array(list, list_length);
End.
