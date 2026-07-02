%   LAB 4 OFFICIAL
%% FUNCTION DECLARATION

A = [2 0 1 -1; 6 3 2 -1; 4 3 -2 3; -2 -6 2 -14];
b = [6; 15; 3; 12];

x = Gaussian_elimination_scaled_partial_pivoting(A, b);
disp(x);


%% QUESTION 2

function x = Gaussian_elimination_scaled_partial_pivoting(A, b)
    Aug = [A, b];
    [n, ~] = size(Aug);
    scalef = zeros(n, 1);
    for i = 1:n
        [sf, ~] = max(abs(Aug(i, :)));
        scalef(i) = sf;
    end
    % scaled partial pivoting now
    for i = 1:n-1
        [~, idx] = max(abs(Aug(i:n, i)./scalef(i:n)));
        idx = idx + i - 1;
        % gotta swap
        if (idx ~= i)
            temp = Aug(i, :);
            Aug(i, :) = Aug(idx, :);
            Aug(idx, :) = temp;
            % one more swap needed, iykyk
            temp2 = scalef(i);
            scalef(i) = scalef(idx);
            scalef(idx) = temp2;
        end
        for j = i+1 : n
            multiplier = Aug(j, i)/Aug(i, i);
            Aug(j, i+1:end) = Aug(j, i+1:end) - multiplier*Aug(i, i+1:end);
        end
    end
    
    % Back-Sub-Sti-Tution
    x = zeros(n, 1);
    for i = n:-1:1
        x(i) = (Aug(i, end) - Aug(i, i+1:n)*x(i+1:n))/Aug(i, i);
    end
end

%% QUESTION 1

function x = Gaussian_elimination_partial_pivoting(A, b)
    Aug = [A, b];
    [n,~] = size(Aug);
    for i = 1:n-1
        % Partial Pivoting
        [~, idx] = max(abs(Aug(i:n, i)));
        idx = idx + i - 1;
        %swapping
        if idx ~= i
            temp = Aug(idx, :);
            Aug(idx, :) = Aug(i, :);
            Aug(i, :) = temp;
        end
        for j = i+1:n
            Aug(j, 1:n+1) = Aug(j, :) - (Aug(j, i)/Aug(i, i))*Aug(i, :);
        end
    end

    % back-sub-stitiution
    x = zeros(n, 1);
    for i = n:-1:1
        x(i) = (Aug(i, n+1) - Aug(i, i+1:n)*x(i+1:n))/Aug(i, i);
    end
end