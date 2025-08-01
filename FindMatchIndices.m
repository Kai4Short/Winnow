function [positions] = FindMatchIndices(array1, array2)
% Fuction FindMatchIndices takes two non empty arrays as inputs and returns 
% a list of index positions from array one of any values that also appear 
% in array 2
%
% Input: array1 = (An array of values which elements will be compared to
%                  that of array2)
%        array2 = (An array of values which elements will be compared to 
%                   that of array1)
%
% Output: positions = (A 1D array containing a list of index positions in 
%                      array 1 of all values that are also found in array 2.)
%
% Author: Kayan Kermani

% creates an empty array called positions that returns a empty array if no 
% elements match within array1 and array2
positions = []; 

% creates a for loop that cycles through array1
for i = 1:length(array1)
    % creates a for loop that cycles through array2
    for j = 1:length(array2)
        % if statement that check if elements within array1 match that of
        % array2 and if true then adds the index value of array1 which
        % element matches array2 to a array called positions.
        if array1(i) == array2(j)
            positions(i) = i;
        end
    end
end

% deletes every elements that is a zero value within the array positions
positions(positions == 0) = [];

end
