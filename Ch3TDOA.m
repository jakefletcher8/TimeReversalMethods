%function to estimate the position of a recorded impulse given the lags
%between receivers, positions of receivers and sampleRate

%limited to 3 receivers for now

function result = Ch3TDOA(lags,RXrows, RXcolumns, sampleRate)

    %if any receiver component isn't 3 elements long then just return 

    if ((size(lags,2) ~= 3) || (size(RXrows,2) ~= 3) || (size(RXcolumns,2) ~= 3) )

        result = 0;
        
        return

    end

    %Find the vector of Ri_1 by dividing sample lags by the sample rate and then multiply by the speed of sound
    %To find the apparent distance between receivers

    Rito1 = 343/sampleRate.*(lags);

    %Form a matrix of K values

    K = zeros(1,3);

    %Iterate over every receiver co ordinate and sum the squared values

    for receiver = 1:1:3

        K(receiver) = RXrows(receiver)^2 + RXcolumns(receiver)^2;
        
    end
    
    %Calculate the 2x2 matrix in the formula that separates x and y by finding
    %it's inverse

    DifferenceMatrix = [(RXcolumns(2)-RXcolumns(1)), (RXrows(2)-RXrows(1)) ; (RXcolumns(3)-RXcolumns(1)), (RXrows(3)-RXrows(1))];

    DifferenceMatrix = -1.*inv(DifferenceMatrix);


    %Set up the 2x1 range difference matrix 

    ranges = [Rito1(2);Rito1(3)];


    %Set up the 2x1 matrix that is added in the formula

    sumMatrix = [-K(2)+K(1);-K(3)+K(1)];

    sumMatrix = 0.5*(ranges.^2 + sumMatrix);

    %Set up a system of equations using symbolic variables and store the
    %equations

    syms R1

    %Overall matrix equation

    Equations = DifferenceMatrix*(ranges.*R1 + sumMatrix);

    %Equations for R1 in terms of x and y

    Equation1 = RXcolumns(1) - Equations(1,:);
    Equation2 = RXrows(1) - Equations(2,:);

    %Form the R1 quadratic using deltax^2 + deltay^2 = R1

    quadratic = Equation1^2 + Equation2^2 == R1^2;

    %Solve it round to get a simplified answer and take the positive value

    root = max(round(solve(quadratic),2));

    %Sub the value found for R1 back into the previous equation and result
    %is [x;y]

    result = DifferenceMatrix*(ranges*root + sumMatrix);

    

end

%[appendix]{"version":"1.0"}
%---
