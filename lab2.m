%% FUNCTION DECLARAION
% Problem 2
x = 1;                      % point of evaluation
K = 16;                     % determines step sizes
plot_error(x,K);

%% GUESTION 2

function y = fin_diff_tan(x,h)
    y = (tan(x+h) - tan(x)) / h;
end

function e = error_fd_tan(x,h)
    e = abs((sec(x)^2) - fin_diff_tan(x,h));
end

function y = cent_diff_tan(x,h)
    y = (tan(x+h) - tan(x-h)) / (2*h);
end

function e = error_cd_tan(x,h)
    e = abs((sec(x)^2) - cent_diff_tan(x,h));
end

function [] = plot_error(x,K)
    k_vals = 1:K;
    h_vals = 10.^(-k_vals);
    error_fd = zeros(1,K);
    error_cd = zeros(1,K);
    
    for k = 1:K
        h = 10^(-k);
        error_cd(k) = error_cd_tan(x,h);
        error_fd(k) = error_fd_tan(x,h);
    end
     % plotting: log-log makes the regimes visible
    figure;
    loglog(h_vals, error_fd, 'r-o', 'LineWidth', 1.2, 'MarkerSize', 6); 
    hold on;
    loglog(h_vals, error_cd, 'b--o', 'LineWidth', 1.2, 'MarkerSize', 6);
    
    fd = error_fd(1)/h_vals(1);
    cd = error_cd(1)/h_vals(1);
    loglog(h_vals, fd*h_vals, 'w--');
    loglog(h_vals, cd*(h_vals.^2), 'w--');
    legend('Forward', 'Central', 'O(h)', 'O(h^2)');

    [~, maxfd] = min(error_fd);
    [~, maxcd] = min(error_cd);

    loglog(h_vals(maxfd), error_fd(maxfd), 'ro', 'MarkerSize',10);
    loglog(h_vals(maxcd), error_cd(maxcd), 'bo', 'MarkerSize', 10);

end


%% QUESTION 1

function y = roots(a,b,c)
    % case 1 : a = 0
    if (a == 0)
        if (b ~= 0)
            y = [0, -c/b, -c/b];
            return;
        else
            y = [0, Inf, Inf];
            return;
        end
    end

    % case 2 : c = 0
    if (c==0)
        y = [0, 0, -b/a];
        return;
    end
    
    % if a!=0, scaling down everything
    scale_factor = max([a,b,c]);
    b = b/scale_factor;
    c = c/scale_factor;
    a = a/scale_factor;

    % scaled. now lets compute discriminant
    discriminant = b^2 - 4*a*c;

    % lets compute first, will check real or complex later
    root = sqrt(abs(discriminant));

    % first same
    if (root == 0)
        y = [0, -b/(2*a), -b/(2*a)];
        return;
    end

    % complex roots
    if (discriminant < 0) 
        y = [1, -b/(2*a), root/(2*a)];
        return;
    end

    % real distinct the only one left
    if (discriminant > 0)
        if (abs(root-b) < eps)
            y = [0, (2*c)/(-b-root), (2*c)/(-b+root)];
            return;
        else
            y = [0, (-b+root)/(2*a), (-b-root)/(2*a)];
            return;
        end
    end
    
    % ho_gya_hopefully
end    