function [hash_value] = Hash31(oneD_array)
% Fuction Hash31 takes a array of values as a input and converts them into
% a unique integer value.
%
% Input: oneD_array = (a 1D array of values could be a character array,
%                     an array of integers or possibly an empty array)
% Output: hash_value = (An integer value calculated from the given 1D
%                       array using the hash 31 algorithm)
%
% Author: Kayan Kermani

% sets the initial value of the hash_value to 0
hash_value = 0;
% sets the initial index value i to 1
i = 1;

% a whileloop that runs until the condition i is less than or equal the
% length of the array is true
while i <= length(oneD_array)
    % updates the hash_value if while condition is true
    hash_value = oneD_array(i) + 31*hash_value;
    hash_value = mod(hash_value, 2^20);
    % index increases by one everytime the while loop is ran
    i = i + 1;
end

end