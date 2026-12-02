%Function to take in an m x n matrix with f number of frames and play it in
%an animation

function playAnimation(input)

%Find sizes of axes by using matrix dimension lengths

x = 1:1:size(input,2);
y = 1:1:size(input,1);

%Create plate object using surf 

map = surf(x,y,input(:,:,1));

%Remove boundary colour

map.EdgeColor = "interp";

%Set limits for axes

xlim([0 size(input,1)]);
ylim([0 size(input,2)]);
zlim([min(input,[],'all') max(input,[],'all')]);

%Label axes 

ylabel 'Y Axis'
xlabel 'X Axis'
zlabel 'Magnitude'
clim([min(input,[],'all') max(input,[],'all')])
title("Acoustic Signal Animation")

colorbar

%Update plot and draw it to screen to make animation

for frame = 1:1:size(input,3)

    map.ZData = input(:,:,frame);
    drawnow;

end

end


%[appendix]{"version":"1.0"}
%---
