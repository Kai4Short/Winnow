function [twoD_array] = Window(w, oneD_array)
% Fuction Window Takes a sequence of integer values and creates a 2D array 
% of windows for a specified window size w. 
%
% Input: w = (the size of the window that is a positive integer > 0)
%        oneD_array = (a 1D array of integer values)
%
% Output: twoD_array = (A 2D array of integer values where each row of the 
%                       array is a window containing w integer values. If 
%                       w is greater than the length of the array, we 
%                       return the array. )
%
% Author: Kayan Kermani

% if statement that returns oneD_array in its orginial form if w is greater
% that the length of oneD_array else runs a for loop
if w > length(oneD_array)
    twoD_array = oneD_array;
else
    % runs a for loop from 1 to length of oneD_array minus w plus one
    % for example given oneD_array length of 10, w of 4 the loop runs
    % for i = 1:7
    for i = 1:length(oneD_array) - w + 1
        % shifts through the oneD_array and takes the first w values from 
        % the array and assigns them to row 1 in twoD_array. We then move 
        % along one position and grab another w values starting from 
        % position 2 and assign them to row 2 in twoD_array.
        twoD_array(i, 1:w) = oneD_array(i:i+w-1);
    end
end

end