%function to create a matrix with a signal on each row, must find the
%longest response and make the columns as long as that one

%Wraps the acousticRoomResponse and then iterates over them to find the
%longest one.

function result = TDOAsignals(room, TX,RXrows,RXcolumns, RXdepth, sampleRate)

    %initialise max length tracking variable

    maxLength = 0;

    %Iterate through all of the possible impulse responses

    for impulse = 1:1:length(RXcolumns)

        %Find the current response 

        response = acousticRoomResponse(room,TX,[RXrows(impulse),RXcolumns(impulse),RXdepth(impulse)],SampleRate=sampleRate);

        %If one is longer than the max one that becomes the new max length 

        if (length(response) > maxLength)

            maxLength = length(response);

        end

    end

    %Initialise a zeros matrix which can fit all of the responses 

    result = zeros(length(RXrows),maxLength);

    %iterate over the receivers again and store the responses in the
    %results matrix

    for signal = 1:1:length(RXrows)

        %Calculate response

        response = acousticRoomResponse(room,TX,[RXrows(signal),RXcolumns(signal),RXdepth(signal)],SampleRate=sampleRate);
        
        %Fill the signal with 0s until the desired length 

        response = paddata(response,maxLength);

        %Put this signal into it's row in the output matrix

        result(signal,:) = response;

    end
    

end

%[appendix]{"version":"1.0"}
%---
