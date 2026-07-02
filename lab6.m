%% FUNCTION CALLS
x_vals = linspace(0, 2, 1000);

y1 = x_vals;
y2 = 2*sin(x_vals);

figure;
plot(x_vals, y1, 'LineWidth', 2); hold on;
plot(x_vals, y2, 'LineWidth', 2);

legend('y = x', 'y = 2sin(x)');
xlabel('x');
ylabel('y');
title('Intersection of y = x and y = 2sin(x)');
grid on;

l = 1e-10;
r = 2;
tol = 1e-8;
itr_cap = 30000;
root = bisection_pt2(l, r, tol, itr_cap);
fprintf('The root found is: %.8f\n', x);
plot(root, root, 'ro', 'MarkerSize', 8, 'LineWidth', 2);
% part 2

%% QUESTION 2

function x = bisection_pt2(l, r, tol, itr_cap)
    fl = l - 2*sin(l);
    fr = r - 2*sin(r);
    if fl*fr > 0
        error('Invalid interval: no sign change');
    end

    x = (l+r)/2;

    for i = 1:itr_cap
        mid = (l+r)/2;
        fmid = mid - 2*sin(mid);

        % stopping: function value
        if abs(fmid) < tol
            x = mid;
            break;
        end

        % stopping: interval shrink
        if abs(r - l) < tol
            x = mid;
            break;
        end

        % update
        if fmid * fl < 0
            r = mid;
            fr = fmid;
        else
            l = mid;
            fl = fmid;
        end

        x = mid;
    end
    fprintf("Steps taken to reach given tolerence : %d \n", i)
end

%% QUESTION 1

function x = bisection(l, r, tol, itr_cap)
    fl = l - 2^((-1)*l);
    fr = r - 2^((-1)*r);
    for i = 1:itr_cap
        mid = (l+r)/2;
        fmid = mid - 2^((-1)*mid);

        %% STOPIING CRITERION - 0
        if (fl*fr >= 0)
            x = (l+r)/2;
            break;
        end
        
        %% STOPPING CRITERION - 1
        if (fmid==0)
            x = mid;
            break;
        end

        %% SROPPING CRITERION - 2
        if ((r-l)/2 < tol)
            x = (l+r)/2;
            break;
        end

        %% UPDATION
        if fmid * fl < 0
            r = mid;
            fr = fmid;
        else
            l = mid;
            fl = fmid;
        end

        x = (l+r)/2;
    end

    if (i==itr_cap) 
        disp("MAX STEPS REACHED");
    end
end