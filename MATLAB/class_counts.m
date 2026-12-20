function x = class_counts(T, year)
% CLASS_COUNTS  Add single ages into the ten classes of the model.
%   T    : table with columns [year, age, female, male]
%   year : the year we want
%   x    : 10x1 vector [F1 F2 F3 F4 F5 M1 M2 M3 M4 M5]'
% Codes in the age column: 999 = total, -1 = unknown age, 100 = 100 or older.

  rows    = T(T(:,1) == year, :);      % keep only this year
  age     = rows(:,2);
  from    = [0 15 25 50];              % first age of classes 1 to 4
  to      = [14 24 49 64];             % last age of classes 1 to 4
  x       = zeros(10,1);

  for sex = 1:2                        % 1 = female, 2 = male
    n      = rows(:, 2+sex);
    offset = 5*(sex-1);
    for i = 1:4
      x(offset+i) = sum(n(age >= from(i) & age <= to(i)));
    end
    % 65+ is total minus unknown minus everybody aged 0 to 64.
    % We do it this way because some very old ages are missing in the
    % migration files.
    x(offset+5) = sum(n(age == 999)) - sum(n(age == -1)) ...
                - sum(n(age >= 0 & age <= 64));
  end
end
