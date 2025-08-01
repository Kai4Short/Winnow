function [match] = SimilarityScore(indices, k_value, string_length)
% Calculates a similarity score by taking a list of matched positions for
% a string and determining what proportion of characters in a string
% matched.
%
% Input: indices = (A 1D array containing a list of indices which
%                   correspond to position matches )
%        K_value = (indicates the length of each match which will be a
%                   positive integer > 0)
%        string_length = (The total length of the string that was
%                         converted into k-grams.)
%
% Output: match = (The percentage of the string that matched, returned as
%                 a decimal)
%
% Author: Kayan Kermani

% sets an empty array
array = [];
% creates an array of positive integers from 1 to length of the
% string_length
arrayofvalues = 1:string_length;

% for loop that loops until the length of indicies
for i = 1:length(indices)
    % updates the empty array with non zero values for what
    % proportions of characters in a string matched.
    array(:, indices(i):indices(i) + k_value - 1) = arrayofvalues(:, indices(i):indices(i) + k_value - 1);
end

% deletes all non zero values, the non zero values indicate no similarties
% in that portion of the string
array(array == 0) = [];

% gives the percentage as a decimal for how much of the string matches
% another
match = length(array)/string_length;

end