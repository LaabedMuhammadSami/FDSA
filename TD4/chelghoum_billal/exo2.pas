Program ordering;
//give a sorted array from n arrays
Uses Wincrt;
Const
  max = 10;
  maxs = 10;
  maxr = 100;
Type
  listing = Array[1..maxs] Of Longint;
Var
  A: Array[1..max] Of listing;
  s: Array[1..max] Of Integer;
  p: Array[1..max] Of Integer;
  RES: Array[1..maxr] Of Longint;
  n, i, j, b, bb, count,order: Integer;
  find: Boolean;
  minval,maxval: Longint;
Begin
  Repeat
    Clrscr;
    Writeln('------------------menu---------------------');
    Writeln('1- for ascending order');
    Writeln('2- for descending order');
    Writeln('3- quit');
    Write('your choice =  ');
    Readln(order);
    Repeat
      If (order<0) Or (order>3) Then
        Begin
          Clrscr;
          Writeln('------------------menu---------------------');
          Writeln('1- for ascending order');
          Writeln('2- for descending order');
          Writeln('3- quit');
          Write('your choice =  ');
          Readln(order);
        End
      Else
        break;
    Until (order>0) And (order<3);
    Case order Of
      1:
         Begin
           Write('enter the number of lists : ');
           Readln(n);
           For b := 1 To n Do
             Begin
               Write('enter the size of array ',b,' : ');
               Readln(s[b]);
               Writeln('**now enter the elements of ',b,'(it must be in order)  ');
               For j:=1 To s[b] Do
                 Begin
                   Write('A[',b,'][',j,'] = ');
                   Readln(a[b][j]);
                 End;
               p[b] := 1;
             End;
           count := 0;
           Repeat
             find := False;
             For b := 1 To n Do
               Begin
                 If (p[b]<=s[b]) Then
                   Begin
                     If (Not find) Or (A[b][p[b]] < minVal) Then
                       Begin
                         minVal := A[b][p[b]];
                         bb := b;
                         find := True;
                       End;
                   End;
               End;
             If find Then
               Begin
                 Count := Count + 1;
                 RES[Count] := minVal;
                 p[bb] := p[bb] + 1;
               End;
           Until Not find;
           Writeln('the final result = ');
           For i := 1 To count Do
             Write(res[i],' | ');
           Readln;
         End;
      2:
         Begin
           Write('enter the number of lists : ');
           Readln(n);
           For b := 1 To n Do
             Begin
               Write('enter the size of array ',b,' : ');
               Readln(s[b]);
               Writeln('**now enter the elements of ',b,'(it must be in order)  ');
               For j:=1 To s[b] Do
                 Begin
                   Write('A[',b,'][',j,'] = ');
                   Readln(a[b][j]);
                 End;
               p[b] := 1;
             End;
           count := 0;
           Repeat
             find := False;
             For b := 1 To n Do
               Begin
                 If (p[b]<=s[b]) Then
                   Begin
                     If (Not find) Or (A[b][p[b]] > maxVal) Then
                       Begin
                         maxVal := A[b][p[b]];
                         bb := b;
                         find := True;
                       End;
                   End;
               End;
             If find Then
               Begin
                 Count := Count + 1;
                 RES[Count] := maxVal;
                 p[bb] := p[bb] + 1;
               End;
           Until Not find;
           Writeln('the final result = ');
           For i := 1 To count Do
             Write(res[i],' | ');
           Readln;
         End;
      3:
         Begin
           Writeln('the end thank you');
         End;
    End;
  Until order = 3;
End.
