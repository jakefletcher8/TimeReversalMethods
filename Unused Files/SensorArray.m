%Function to create a plate with sensors (1s) placed at desired positions

function arrayPlate = SensorArray(plateHeight,plateWidth,sensorRows,sensorColumns)

    %Initialise a zeros matrix the size of the plate

    plate = zeros(plateHeight,plateWidth);

    %If the sensor vector lengths dont match then return from the function
    %and display error

    if length(sensorRows) ~= length(sensorColumns)

        %Empty plate

        arrayPlate = [];
        disp("Error in sensor dimensions")
        return

    end
    
    %Iterate through every sensor in the input

    for index = 1:1:length(sensorRows)
        
        %If the position of the sensor is outwith the plate then output an
        %error and continue onto the next sensor without adding it to the
        %plate

        if (sensorRows(index) > plateHeight) || (sensorRows(index) < 1) || (sensorColumns(index) > plateWidth) || (sensorColumns(index) < 1)

            message = ["Sensor", num2str(index), "out of plate bounds - Sensor not added to plate"];

            disp(message)
            continue

        end

        %If no errors then add the sensor to the given position

        plate(sensorRows(index),sensorColumns(index)) = 1 + 1i;

    end

    %Return the result

    arrayPlate = plate;

end



%[appendix]{"version":"1.0"}
%---
