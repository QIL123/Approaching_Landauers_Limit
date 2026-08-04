function [colors]=PlotColorGenInterpolation(Force,option)
% This function generates a color palette based on the input vector Force.
% The colors are interpolated between a start and end color, which are
% determined by the specified option.
num_colors=length(Force);

Force_normalized = (Force - min(Force)) / (max(Force) - min(Force));

if option==1
    start_color = [0 ,125,255] / 255;  % blue
    end_color = [255, 0, 0] / 255;    % red
elseif option==2
    start_color = [73, 0, 106] / 255;  % green these 
    end_color = [239,59,44] / 255;    % Purple
elseif option==3
    start_color = [255, 255, 255] / 255;  % white
    end_color = [50,255,50] / 255;    % light green
elseif option==4
    start_color = [0, 125, 255] / 255;  % blue
    end_color = [49,163,84] / 255;    %  green    
elseif option==5
    start_color = [120,198,121] / 255;  % light green
    end_color = [255,255,120] / 255;    % yellow
elseif option==6
    start_color = [254,204,92] / 255;  % Oragne
    end_color = [189,0,38] / 255;    % dark red
end
% Generate the palette by interpolating between the start and end colors
colors = zeros(num_colors, 3);
for i = 1:3
    colors(:, i) = start_color(i) + Force_normalized * (end_color(i) - start_color(i));
end
end