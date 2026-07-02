%% FUNCTION CALLS HERE

xx = [0.5 1 1.5 2];
er = lg_interpolation(xx);
% Calculate and display the error for each interpolation point
disp('Errors at interpolation points:');
disp(er);

%x = [-0.1; 0; 0.2; 0.3; 0.05];
%y = [17.3; 2; 5.19; 1; 3.1250];
%div_diff(x, y);

x = [0; 0.25; 0.5; 1; 1.25];
y = [0; 23.04; 47.37; 97.45; 123.66];
%spline_itrpl(x, y);

%% QUESTION 3

function spline_itrpl (x, y)
    % gotta take natural spline
    n = length(x);
    
    h = zeros(1, n-1);
    for i = 1:n-1
        h(i) = x(i+1) - x(i);
    end
    A = zeros(n, n);
    b = zeros(n, 1);

    for i = 2:n-1
        A(i, i-1) = h(i-1);
        A(i, i) = 2*(h(i-1)+h(i));
        A(i, i+1) = h(i);
        b(i) = 3*((y(i+1)-y(i))/h(i) - (y(i)-y(i-1))/h(i-1));
    end
    % bdry-cdn
    A(1, 1) = 1;
    A(n, n) = 1;
    M = A\b;

    % evaluate the function further
    polynomial(x, y, M, h);
end

function polynomial(x, y, M, h)
    n = length(x);
    for i = 1:n-1
        a = y(i);
        b = (y(i+1)-y(i))/h(i) - (2*M(i)+M(i+1))*(h(i)/3);
        c = M(i);
        d = (M(i+1)-M(i))/(3*h(i));
        s{i} = @(t) a + b*(t-x(i)) + c*(t-x(i)).^2 + d*(t-x(i)).^3;
        fprintf("%f %f %f %f \n", a, b, c, d);
        if (i==1 || i==n-1)
            fprintf("Speeds : %f \n", b);
        end
    end

    % Evaluate the spline at the specified points
    figure;
    hold on;
    for i = 1:n-1
        t = linspace(x(i), x(i+1), 100);
        plot(t, s{i}(t));
    end
    x = linspace(0, x(n), 1000);
    y = 98.928.*(x);
    plot(x, y);
    hold off;

    % evaluating value
    i = 1;
    while ~(x(i)<=0.75 && x(i+1)>=0.75)
        i = i+1;
    end
    fprintf("Time taken for three quarters mile = %f \n", s{i}(0.75));
    fprintf("Error : %f \n", s{i}(0.75)-71.80);
end


%% QUESTION 2

function div_diff(x, y)
    n = length(x);
    diff = zeros(n, n);

    % first column
    diff(:,1) = y(:);

    % divided difference table
    for j = 2:n
        for i = 1:n-j+1
            diff(i,j) = (diff(i+1,j-1) - diff(i,j-1)) / (x(i+j-1) - x(i));
        end
    end

    % coefficients
    a = diff(1,:);

    interpolate(a, x, y);
end
function interpolate(a, x, y)
    x_pts = linspace(-0.2, 0.5, 1000);
    y_pts = ones(size(x_pts)).*a(1);
    close all;
    hold on;
    %plot(x_pts, y_pts);
    
    prod_term = ones(size(x_pts));
    for i = 2:length(a)
        prod_term = prod_term .* (x_pts - x(i-1));
        y_pts = y_pts + a(i).*prod_term;
        if i>=4
            plot(x_pts, y_pts);
            fprintf("Value of f(0.1) = %f on iteration : %d\n", interp1(x_pts, y_pts, 0.1), i);
            fprintf("Value of f(0.4) = %f on iteration : %d\n", interp1(x_pts, y_pts, 0.4), i); 
        end
    end

    for i = 1:length(x)
        plot(x(i), y(i), 'r-o');
    end

    hold off;
    grid on;
   
end


%% QUESTION 1

function error = lg_interpolation(xx)
    error = zeros(1, length(xx));
    y = f1(xx);
    
    figure;
    hold on;
    xxx = linspace(0.4, 2.1, 1000);
    func = zeros(size(xxx));
    for i = 1:length(xx)
        Li = ones(size(xxx));
    
        for j = 1:length(xx)
            if j ~= i
                Li = Li .* (xxx - xx(j)) / (xx(i) - xx(j));
            end
        end
    
        func = func + y(i) * Li;
    
        plot(xxx, func, 'LineWidth', 1.5);
    
        error(i) = abs(f1(1.75) - interp1(xxx, func, 1.75));
    end
    plot(xxx, f1(xxx), 'LineWidth', 2);
    for i=1:length(xx)
        plot(xx(i), f1(xx(i)), 'r-o');
    end
    hold off;
    grid on;
    set(gca, 'GridColor', [0.2 0.2 0.2]);
end

function y = f1(x)
    y = cos(log(x));
end