%% FUNCTION CALLS

%root = function1(3.6,3.7, 1e-6, 500);
%fprintf("Root of the given function is : %.6f\n", root);

%root2 = function2(1, 1e-8, 500);
%fprintf("Root of the second function is : %.8f\n", root2);

x = [0;0;0];
root3 = function3(x, 1e-6, 500);
fprintf("Root of the third function is : %.6f %.6f %.6f\n", root3(1), root3(2), root3(3));

%% QUESTION 3

function root = function3(x, tol, max_step)
    root = x;
    for i = 1:max_step
        dx = DF(x)\((-1).*F(x));
        t = x + dx;

        if (norm(dx, inf) < tol)
            root = t;
            break;
        end
        x = t;
    end
end

function y = DF(x)
    y = [6 2*x(3)*sin(x(2)*x(3)) 2*x(2)*sin(x(2)*x(3));...
        x(1)/sqrt(x(1)^2 + sin(x(3))+1.06) 9 cos(x(3))/sqrt(x(1)^2 + sin(x(3))+1.06);...
        -3*x(2)*exp(-1*x(1)*x(2)) -3*x(1)*exp(-1*x(1)*x(2)) 60];
end

function y = F(x)
    y = [(6*x(1))-(2*cos(x(2)*x(3)))-1;...
        9*x(2)+sqrt(x(1)^2 + sin(x(3)) + 1.06)+0.9;...
        60*x(3)+3*exp((-1)*x(1)*x(2))+(10*pi)-3];
end

%% QUESTION 2

function root = function2(x, tol, max_step)
    % Newton Method
    root = NaN;
    for i = 1:max_step
        if abs(dg(x)) < tol
            root = x;
            break;
        end
        t = x - g(x)/dg(x);
        if (abs((t-x)/t) < tol)
            root = t;
            break;
        end
        x = t;
    end

    % Lil bit of plotting
    % Plotting
    x_vals = linspace(0, 2, 1000);
    y = g(x_vals);
    y_prime = dg(x_vals);
    
    plot(x_vals, y, 'b', 'LineWidth', 1.5);
    hold on;
    plot(x_vals, y_prime, 'r', 'LineWidth', 1.5);
    plot(root, g(root), 'g-o');
    xlabel('x');
    ylabel('Value');
    title('g(x) and dg(x)');
    legend('g(x)', 'dg(x)');
    grid on;
    hold off;
end

function y = dg(x)
    y = 2.*x - 2*(exp((-1).*x)).*(1.-x) - 2*(exp((-2).*x));
end

function y = g(x)
    y = (x.^2) - 2*(exp((-1).*x)).*x + exp((-2).*x);
end
%% QUESTION 1

function root = function1(x_pre, x_cur, tol, max_step)
    root = NaN;

    % Plot function
    x = linspace(0, 4, 500);
    y = f(x);
    plot(x, y);
    title('Graph of the Function');
    xlabel('x');
    ylabel('y');
    hold on;

    % Secant method
    for i = 1:max_step
        den = f(x_cur) - f(x_pre);
        if abs(den) < 1e-12
            return;
        end

        t = x_cur - f(x_cur) * (x_cur - x_pre) / den;

        if abs(f(t)) < tol || abs((t - x_cur)/x_cur) < tol
            root = t;
            break;
        end

        x_pre = x_cur;
        x_cur = t;
    end

    if ~isnan(root)
        plot(root, f(root), 'ro');
    end

    hold off;
end

function y = f(x)
    y = x.^2 .* abs(sin(x)) - 4;
end