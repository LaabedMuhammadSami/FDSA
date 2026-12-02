//-We begin by asking the user for an integer NB, then we display it with its
// digits sorted in ascending order and in descending order.
//-We use a function called get_min_index which purpose is to find the position
// of the smallest digit of an integer n (counting from the right, starting at 0)
// in the following way:
// -We set min to the last digit of n and the index to 0.
// -While n > 0 we will:
//  -If the current digit (n mod 10) is smaller than min we update min and the index.
//  -Increment the position i by 1 and set n to n div 10.
//-We use a function called get_digit_by_index which purpose is to return the
// digit of n at position i: (n div 10^i) mod 10.
//-We use a function called remove_digit_by_index which purpose is to remove the
// digit at position i from n (e.g. removing position 1 from 1234 gives 124) in the following way:
// -We keep the digits to the left of position i: (n div 10^(i + 1)) * 10^i.
// -We keep the digits to the right of position i: n mod 10^i.
// -We add the two parts together.
//-We use a function called num_digit which purpose is to count the digits of n
// (we set the count to 0, then while n > 0 we increment it and set n to n div 10).
//-We initialize a copy _NB to NB, a variable i to 1, and ascending and descending to 0.
//-While _NB > 0 we will:
// -Find the smallest digit of _NB using get_min_index and get_digit_by_index.
// -Add it to descending at the position given by i (the smallest digits end up
//  on the right).
// -Add it to ascending at position 10^(num_digit(NB) - 1) div i (the smallest
//  digits end up on the left).
// -Remove that digit from _NB using remove_digit_by_index.
// -Multiply i by 10.
//-We display ascending and descending.

program exercise_9;
uses math;

var
    i, _NB, NB, ascending, descending: int64;

function get_min_index(n: int64):integer;
    var
        i, min: integer;

    begin
        i := 0;
        get_min_index := 0;
        min := n mod 10;

        while(n > 0) do
            begin
                if(n mod 10 < min) then
                    begin
                        min := n mod 10;
                        get_min_index := i;
                    end;
                
                i := i + 1;
                n := n div 10;
            end;
    end;

function get_digit_by_index(n: int64; i: integer): integer;
    begin
        get_digit_by_index := (n div trunc(power(10, i))) mod 10;
    end;

function remove_digit_by_index(n: int64; i: integer): int64;
    begin
        remove_digit_by_index := (n - ((n div trunc(power(10, i))) mod 10) * trunc(power(10, i))) div trunc(power(10, i + 1)) * trunc(power(10, i)) + (n mod trunc(power(10, i)));
    end;

function num_digit(n: int64): integer;
    begin
        num_digit := 0;

        while(n > 0) do
            begin
                num_digit := num_digit + 1;

                n := n div 10;
            end;
    end;

begin
    i := 1;

    descending := 0;
    ascending := 0;

    write('Enter a valid integer NB: ');
    read(NB);

    _NB := NB;

    writeln(_NB);
    while(_NB > 0) do
        begin
            descending := descending + get_digit_by_index(_NB, get_min_index(_NB)) * i;
            ascending := ascending + get_digit_by_index(_NB, get_min_index(_NB)) * (trunc(power(10, num_digit(NB) - 1)) div i);

            _NB := remove_digit_by_index(_NB, get_min_index(_NB));

            i := i * 10;
        end;

    writeln('   Ascending order: NB = ', ascending);
    writeln('   Descending order: NB = ', descending);
end.
