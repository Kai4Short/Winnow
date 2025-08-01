function [Final_string] = StripString(Original_string)
% Fuction StripString removes whitespaces and other unprintable 
% characters, plus converts all uppercase characters to lowercase. 
%
% Input: Original_string = (A string (i.e., an array of characters))
% Output: Final_string = (An array of characters that has unprintable 
%                         characters & whitespaces stripped out and any 
%                         uppercase characters converted to lowercase.
%                         If the string inputted is empty or every value is 
%                         removed during stripping phase and empty array is 
%                         returned)
%
% Author: Kayan Kermani

% creates an empty array called Final_string that returns a empty array if 
% the orginal string is empty or every value is removed during stripping
% phase
Final_string = [];

% a for loop that runs until the length of the orginal string
for i = 1:length(Original_string)
    % if the ascii value of the original string element is within the 
    % acceptable range then the final_string array gets updated with that
    % elements corresponding ascii value
    if Original_string(i) >= 33 && Original_string(i) <= 126
        Final_string(i) = Original_string(i);
        % deletes every elements that is a zero value within the array 
        Final_string(Final_string == 0) = [];
    end
end

% returns the Final_string array in lowercase and in string format
Final_string = lower(char(Final_string));

end