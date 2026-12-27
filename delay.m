%Function to delay an input signal by an integer number of samples

function delayedSignal = delay(signal, delays)

%If number of delays exceeds the signal length then return

if delays >= size(signal,2)

    delayedSignal = zeros(1,length(signal));

    return 

end

%If there is no delay to be added 

if delays == 0 

    %just return the original signal

    delayedSignal = signal;

    return

end

%Store length of the input signal

signal_length = length(signal);

%Initialize a zero vector to store the delayed signal in 

result = zeros(1,signal_length);

int_delays = abs(round(delays));

%If delays are negative then run the negative delay code

if delays < 0 

    for sample = 1:1:(signal_length-1-int_delays)

        %Sample needs to only consider (signal_length - delays) number of samples, so iterate between delays : length
        %MATLAB starts at 1 index so add 1 to result indexing
        %To check from start of signal look at current sample+1 and subtract
        %the offset (delays)

        result(sample) = signal(int_delays+sample);

    end
    
    delayedSignal = result;

    return

else

%Iterate over the remaining length of the signal length

for sample = int_delays:1:signal_length-1

    %Sample needs to only consider (signal_length - delays) number of samples, so iterate between delays : length
    %MATLAB starts at 1 index so add 1 to result indexing
    %To check from start of signal look at current sample+1 and subtract
    %the offset (delays)

    result(sample+1) = signal(sample-int_delays+1);

end

%return the result in delayedSignal

delayedSignal = result;

end

end