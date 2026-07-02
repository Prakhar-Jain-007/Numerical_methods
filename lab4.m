A = [2 0 1 -1; 6 3 2 -1; 4 3 -2 3; -2 -6 2 -14];
b = [6; 15; 3; 12];
%disp(size(A));
%disp(size(b));

y = Gaussian_elimination_scaled_partial_pivoting(A, b);
z = Gaussian_elimination_partial_pivoting(A, b);

disp(y);
disp(z);


%% QUESTION 1
function x = Gaussian_elimination_partial_pivoting(A, b)
 Aug = [A, b];
 [m, n] = size(Aug);
 for k = 1:m-1
 [~, max_idx] = max(abs(Aug(k:m, k)));
 % now swapp
 temp = Aug(k, 1:n);
 Aug(k, 1:n) = Aug(k+max_idx-1, 1:n);
 Aug(k+max_idx-1, 1:n) = temp;
 % eliminate entries below the pivot
 for i = k+1:m
 factor = Aug(i, k) / Aug(k, k);
 Aug(i, k:m+1) = Aug(i, k:m+1) - factor * Aug(k, k:m+1);
 end
 end

 % now finding solution
 x = zeros(m,1);
 for i = m:-1:1
 x(i) = (Aug(i,end) - Aug(i,i+1:m)*x(i+1:m)) / Aug(i,i);
 end
end

%% QUESTION 2
function x = Gaussian_elimination_scaled_partial_pivoting(A, b)
 Aug = [A, b];
 [m, n] = size(Aug);
 for k = 1:m-1
 % scaling first
 % compute scale factors for rows k:m (max abs value in each row of A)
 s = zeros(m,1);
 for j = k:m
 s(j) = max(abs(Aug(j,1:n-1)));
 if s(j) == 0
 s(j) = 1; % avoid division by zero for zero rows
 end
 end
 ratios = abs(Aug(k:m,k)) ./ s(k:m);
 [~, rel_idx] = max(ratios);
 % convert relative index to absolute row index by swapping target row into position k
 if rel_idx > 1
 target = k + rel_idx - 1;
 temp = Aug(k, 1:n);
 Aug(k, 1:n) = Aug(target, 1:n);
 Aug(target, 1:n) = temp;
 end
 [~, max_idx] = max(abs(Aug(k:m, k)));
 % now swapp
 temp = Aug(k, 1:n);
 Aug(k, 1:n) = Aug(k+max_idx-1, 1:n);
 Aug(k+max_idx-1, 1:n) = temp;
 % eliminate entries below the pivot
 for i = k+1:m
 factor = Aug(i, k) / Aug(k, k);
 Aug(i, k:m+1) = Aug(i, k:m+1) - factor * Aug(k, k:m+1);
 end
 end

 % now finding solution
 x = zeros(m,1);
 for i = m:-1:1
 x(i) = (Aug(i,end) - Aug(i,i+1:m)*x(i+1:m)) / Aug(i,i);
 end
end