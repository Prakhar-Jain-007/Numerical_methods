%% FUNCTION CALLS

plot_cond_no_vand(4, 17);
plot_hilb(4,11)
plot_cond_no_tridiag(5,200);

%% QUESTION 2

function k = cond_no_tridiag(n)
    % first defining tridiagonal matrix
    A = zeros(n, n);
    for i = 1:n
        for j = 1:n
            if (i==j)
                A(i, j) = 2;
            elseif (abs(i-j)==1)
                A(i, j) = -1;
            else
                A(i, j) = 0;
            end
        end
    end
    k = cond(A);
end
    
function [] = plot_cond_no_tridiag(n1, n2)
    l = n2-n1+1;
    k_vals = n1:n2;
    cond_no = zeros(l, 1);
    for i = 1:l
        cond_no(i) = cond_no_tridiag(k_vals(i));   % FIXED
    end

    % plotting
    figure;   % FIXED
    loglog(k_vals, cond_no, 'r-o', 'LineWidth', 2, 'MarkerSize', 5);  % FIXED
    title('condition number of tridiagonal matrix');
    xlabel('dimension of matrix');
    ylabel('condition number of matrix');
    grid on;
end

function k = cond_no_vand(n)
    % lets construct vandermonde matrix
    A = ones(n, n+1);
    for i = 1:n
        for j = 1:n
            A(i,j+1) = A(i, j)*i;
        end
    end
    k = cond(A);
end

function [] = plot_cond_no_vand(n1, n2)
    l = n2 - n1 + 1;
    k_vals = n1:n2;
    cond_no = zeros(l,1);
    for i = 1:l
        cond_no(i) = cond_no_vand(k_vals(i));
    end
    figure;   % FIXED
    grid on;
    title('Condition Number of Vandermonde Matrices');
    loglog(k_vals, cond_no, 'r-o', 'LineWidth', 2, 'MarkerSize', 5);
    xlabel('dimension of matrix');
    ylabel('condition number of matrix');
end

%% QUESTION 1

function [e,k] = Error_hilb(n)
    A = hilb(n);
    x_tru = ones(n, 1);
    b = A*x_tru;
    
    x_comp = A\b;
    e = norm(x_tru-x_comp, inf);
    k = cond(A);
end

function [] = plot_hilb(n1,n2)
    l = n2 - n1 + 1;
    N = n1:n2;
    E = zeros(1,l);
    K = zeros(1,l);

    for i = 1:l
        [E(i), K(i)] = Error_hilb(N(i));
    end

    figure;   % FIXED

    subplot(1,2,1)
    loglog(N, E, 'r-o', 'LineWidth', 2, 'MarkerSize', 3);
    xlabel('dimensions of matrix'); 
    ylabel('Error');
    set(gca,'fontsize',14);

    subplot(1,2,2);
    loglog(N, K, 'b-o', 'LineWidth', 2, 'MarkerSize', 3);
    xlabel('dimensions of matrix'); 
    ylabel('Condition number');
    set(gca,'fontsize',14)

    sgtitle('Hilbert Matrix - errors/condition numbers vs dimensions');
end