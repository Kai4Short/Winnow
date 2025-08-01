function [hasharray] = HashList(cell_array)
% Calculates the hash31 value for every string stored in a cell array by
% using the fuction Hash31 to generate a sequence of hashed values (i.e, 
% integer values)
%
% Input: cell_array = (A 1xn cell array where each element of the array is 
%                      a string (i.e., an array of characters).)
% Output: hasharray = (A 1xn array containing hash values for the 
%                       corresponding elements of the cell array. )
%
% Author: Kayan Kermani

% runs a for loop until the length of cell_array
for i = 1:length(cell_array)
    % grabs each element (string) stored within a cell array and runs it 
    % through the fuction Hash31 and stores the calculated hash31 value
    % within a array
    hasharray(i) = Hash31(cell_array{i});
end

end