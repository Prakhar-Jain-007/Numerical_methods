% LAB 1

%% FUNCTION CALLS HERE
%% Testing code - you can copy and paste this section into your MATLAB file, and run it to check if your functions give the desired outputs. You can match them with the results shared (i.e. the output of this script)
elements = system_elements(2,3,-1,2);
fprintf("The elements of the system F(2,3,-1,2) is:\n");
disp(elements);
fprintf("The number of elements in the system is: %d\n", no_of_elements(2,3,-1,2));
if length(elements) == no_of_elements(2,3,-1,2)
    fprintf("This matches the number of elements in the list displayed above, which we got from the system_elements function!\n");
end
fprintf("The Underflow Level of the system is: %f\n", UFL(2,-1));
fprintf("The Overflow Level of the system is: %f\n", OFL(2,3,2));

% Other test cases
% Case 1
elements = system_elements(10,1,1,1); 
% We can easily see that this system must consist of integers from -9 to 9.
% Let us check if our functions reflect the same.
fprintf("\nThe elements of the system F(10,1,1,1) is:\n");
disp(elements);
fprintf("The number of elements in the system is: %d\n", no_of_elements(10,1,1,1));
if length(elements) == no_of_elements(10,1,1,1)
    fprintf("This matches the number of elements in the list displayed above, which we got from the system_elements function!\n");
end
fprintf("The Underflow Level of the system is: %f\n", UFL(10,1));
fprintf("The Overflow Level of the system is: %f\n", OFL(10,1,1));

fprintf("\nVisualizing the elements of both systems on the number line, we get:\n");
figure;
subplot(2,1,1);
plot_system(2,3,-1,2);
subplot(2,1,2);
plot_system(10,1,1,1);

%% QUESTION 2

function [] = plot_system(beta, t, L, U)
    x = system_elements(beta, t, L, U);
    n = no_of_elements(beta, t, L, U);
    y = zeros(n, 1);

    plot(x, 0, 'b-o', 'MarkerSize', 5);
    xlabel('system elements in give floating point system');
    title('SYSTEM ELEMENTS : Check that the spacing is quite less near 1, and increases as we move towards the OFL')
    grid on;
end

%% QUESTION 1

function y = system_elements(beta, t, L, U)
    yo = (1:beta-1)/beta;
    for k=2:t
        to_add = [];
        for j=0:beta-1
            to_add = [to_add, yo+(j/(beta^k))];
        end
        yo = to_add;
    end
    y = [];
    for e=L:U
        y = [y, yo*(beta^e)];
    end
    % final touche
    y = [-y(end:-1:1), 0, y];
    y = y';
end

function y = UFL(beta, L)
    y = beta^(L-1);
end

function y = OFL(beta, t, U)
    y = (1 - beta^(-t)) * (beta^U);
end

function y = no_of_elements(beta, t, L, U)
    y = 1 + 2*((beta-1) * (beta^(t-1)))*(U-L+1);
end