function direction = findLags(receivedSignals)

    %If the vector is only one receiver just return 0 cause there is no
    %delay between a receiver and itself

    if isscalar(receivedSignals)

        direction = 0;

        %Exit the function

        return;

    end

    %Store the length of the input vector

    receiverCount = size(receivedSignals,1)

    %Initialise output vector of delays

    delayVector = zeros(1,receiverCount);

    %Take the first signal in the input as the reference

    referenceSignal = receivedSignals(1,:);

    refSignLength = size(receivedSignals,2);

    %Iterate through each receiver and compute a cross correlation

    figure(1);

    plot(referenceSignal)

    xlabel 'Sample'

    title("Reference Signal")

    for receiver = 2:1:receiverCount

        %Compute the cross correlation

        [GCC, lags] = xcorr(referenceSignal,receivedSignals(receiver,:));

        %Find the sample value for max correlation in the GCC

        [maxCorr, timeValue] = max(GCC);

        %If for whatever reason a 0 is returned put infinity in the delays

        if maxCorr == 0 
    
           delayVector(receiver) = inf;

        else

        %If a max value is found store the number of delays in the result,
        %take off offset which is equal to column length of input vectors,
        %multiply by -1 to flip it back

        delayVector(receiver) = -1*(timeValue - refSignLength);

        end
    
        figure(receiver);

        subplot(2,1,1)

        plot(receivedSignals(receiver,:))

        xlabel 'Sample'

        title("Compared Signal")

        subplot(2,1,2)

        plot(lags,GCC)

        xlabel 'Lag'
        title("Cross Correlation")
    
    end

    %Store delayVector to the result and return

    direction = delayVector;

end
