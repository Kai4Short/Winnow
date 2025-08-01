function [tworow_array] = Fingerprint(twoD_array)
% Fuction Fingerprint Takes a set of windows (in the form of a 2D array) 
% and calculates a document fingerprint using the winnowing algorithm 
% (i.e., we select the rightmost minimum from each window). It will return 
% the document fingerprint as a 2D array in which each column contains a 
% winnowed value and its corresponding position. 
%
% Input: twoD_array = (A n x w 2D array representing a set of windows, 
%                      where each window has w values in it.)
% Output: tworow_array = (A 2 row 2D array representing a fingerprint, 
%                         which consists of a set of winnowed values 
%                         of the output, therefore, contains a hash 
%                         value/position pair.)
%
% Author: Kayan Kermani

% grabs the amount of the rows from the array twoD_array
[row, ~] = size(twoD_array);

% runs a for loop from 1 to row
for i = 1:row
    % runs each row through the RightMin fuction grabing both the right
    % most minimum value and its corresponding index within that row
    [min(i), pos(i)] = RightMin(twoD_array(i,:));
end


% runs a for loop from 1 to length postion
for j = 1:length(pos)
    % changes the value of the postion index to that of the original 
    % hash value sequence
    pos(j) = pos(j) + j - 1;
end

disp(min)
disp(pos)

% concatenates both the rightmost minimum values and its corresponding 
% index value 
tworow_array = [min; pos];

% deletes any occurences of same columns
tworow_array = unique(tworow_array.',"rows", 'stable').';