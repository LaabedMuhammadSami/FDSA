Program exercice;
Uses Wincrt;
Var
  NB : Integer;
{$i f1.pas}
{$i f2.pas}
Begin
  Repeat
    Clrscr;
    Write('Enter an integer N: ');
    Readln(NB);
    f1(NB);
    f2(NB);
    Readln;
  Until Readkey = Chr(27) ;
End.
