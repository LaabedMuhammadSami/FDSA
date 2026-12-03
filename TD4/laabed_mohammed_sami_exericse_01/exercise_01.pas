Program exercise_01;
//A program made by Laabed Mohammed Sami to count and display the increasing-order sub-arrays of an array.

//Including used libraries.
uses crt;

const
    MAXSIZE = 100;

//Initializing array type.
type
    integer_array = array[1..MAXSIZE] of integer;

//Initializing variables.
var
    array_size: integer;
    arr: integer_array;

//Including used modules.
{$i read_array.pas}
{$i increasing_sequences_counter.pas}

BEGIN{1}
    repeat
        writeln('-------------------------Increasing Subarrays Counter-------------------------');

        //Ask user for array size.
        write('-Enter the size of the array: ');
        readln(array_size);

        writeln();

        //Ask user for array elements values.
        read_array(array_size, arr);

        writeln();

        //Count and display increasing-order sequences.
        increasing_sequences_counter(array_size, arr);
    until (readkey = chr(27));
END.
