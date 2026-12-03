procedure increasing_sequences_counter(array_size: integer; var arr: integer_array);
    //Declaring variables.
    var
        i, count: integer;
        increasing: boolean;

    begin
        //Initializing variables.
        increasing := false;
        count := 0;

        for i := 2 to array_size do
            begin
                //Check if currently in an increasing sequence.
                if((increasing = false) AND (arr[i] >= arr[i - 1])) then 
                    begin
                        // increment number of increasing sequences.
                        count := count + 1;
                        //Start displaying the current increasing sequence.
                        write('  The increasing sequence number ', count, ' is: ');
                    end;

                //Write last element in the increasing sequence.
                if((arr[i] >= arr[i - 1]) OR (increasing)) then write(arr[i - 1], ' ');

                if(arr[i] >= arr[i - 1]) then increasing := true
                else
                    begin
                        writeln();
                        increasing := false;
                    end;
            end;

        //Writing last element in the array if it was increasing.
        if(increasing) then writeln(arr[i]);

        writeln();

        //Displaying number of increasing-order sequences.
        writeln('The total number of increasing-order sequences is: ', count);
    end;