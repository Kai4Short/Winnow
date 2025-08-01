function [m, pos] = RightMin(array_values)
% Fuction RightMin finds the rightmost minimum value and position within an
% array of values
%
% Input: array_values = (a 1D array of values that holds atleast one value)
% Output:  m = An integer value of the minimimum value 
%          pos =  An integer value of the rightmost position of the 
%                 minimum value)
%
% Author: Kayan Kermani

[m, pos] = min(array_values);

for i = 1:length(array_values)
    if array_values(i) == m
        pos = i;
    end
end