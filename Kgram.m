function [cell_array] = Kgram(k, string)
% Take a string and divide it into a sequence of k-grams, where each 
% element is k characters long.  
%
% Input: k = (A string in the form of an array of characters)
%        string = (A k value that is a positive integer > 0 )
%
% Output: cell_array = (A 1xn cell array where each element of the array is 
%                       one of the k-grams.)
%
% Author: Kayan Kermani

% defines the input string as a cell array of 1x1 returning the orignial 
% string if the k value is > than the length of the string
cell_array = {string};

% runs a for loop until length of the string minus the k value plus 1
% (for example, for length(string) = 5 and k value = 2 run loop for 
% i = 1:4
for i = 1:length(string) - k + 1
    % divides the string by k amounts and adds then divides string into a
    % cell array
    cell_array{i} = string(i:i + k - 1);
end

end