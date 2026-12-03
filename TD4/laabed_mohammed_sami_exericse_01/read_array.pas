procedure read_array(array_size: integer; var arr: integer_array);
    //Declaring variables.
    var
        i: integer;

    begin
        //Iterate thorugh every index of the array.
        for i := 1 to array_size do
            begin
                //Ask user for value of the ith element.
                write('  Enter sequence[', i, ']: ');
                read(arr[i]);
            end;
    end;