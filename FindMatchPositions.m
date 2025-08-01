function [index1, index2] = FindMatchPositions(Finger1, Finger2)
% Fuction FindMatchPositions takes two fingerprints (a 2D array where each
% column contains a hash value and its corresponding position) as inputs
% and uses the fuction FindMatchIndices to return two 1D arrays one
% containing a list of index positions in string 1 of all values that are
% also found in string 2 and the other containing a list of index
% positions in string 2 of all values that are also found in string 2.
%
% Input: Finger1 = (A fingerprint for string 1 which is a 2D array where
%                  each column contains a hash value and its corresponding
%                  position)
%        Finger2 = (A fingerprint for string 2 which is a 2D array where
%                  each column contains a hash value and its corresponding
%                  position)
%
% Output: index1 = (A 1D array containing a list of index positions in
%                   string 1 of all values that are also found in string 2.)
%         index2 = (A 1D array containing a list of index positions in
%                   string 2 of all values that are also found in string 2.)
%
% Author: Kayan Kermani

% grabs the first row for both fingerprints
array1row1 = Finger1(1,:);
array2row1 = Finger2(1,:);

% runs both the arrays through the fuction FindMatchIndices to check for
% similar values
pos_array1 = FindMatchIndices(array1row1, array2row1);
pos_array2 = FindMatchIndices(array2row1, array1row1);

% creates an empty array for both array1 and array2 which is later updated
% depending of if any occurences of similar values are found
index1 = [];
index2 = [];

% a for loop that runs until the length of the pos_array1
for i = 1:length(pos_array1)
    % writes down the index  of the matching hash value(i.e, value below
    % matching hash value)
    index1(i) = Finger1(2, pos_array1(i));
end

% a for loop that runs until the length of the pos_array2
for j = 1:length(pos_array2)
    % writes down the index of the matching hash value(i.e, value below
    % matching hash value)
    index2(j) = Finger2(2, pos_array2(j));
end

end