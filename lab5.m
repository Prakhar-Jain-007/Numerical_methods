%% FUNCTION DECLARATION

%A = [10 -1 2 0; -1 11 -1 3; 2 -1 10 -4; 0 3 -1 8];
%b = [6; 25; -11; 15];
%maxx = 500;
%tol = 1e-4;
%x_0 = zeros(length(b), 1);

A = [4 -1 0 0 0 0;...
    -1 4 -1 0 0 0;...
    0 -1 4 0 0 0;...
    0 0 0 4 -1 0;...
    0 0 0 -1 4 -1;...
    0 0 0 0 -1 4];
b = [0; 5; 0; 6; -1; 6];
maxx = 500;
tol = 1e-8;
x_0 = zeros(length(b), 1);
rlxn = [1.05; 1.10; 1.15];
[n, spktrl_rad] = no_of_iterations(A, b, maxx, tol, x_0,  rlxn);

disp(n);
disp(spktrl_rad);


%% QUESTION 1-2

function [no, rho_vals] = no_of_iterations(A, b, maxx, tol, x_0, rlxn_arr)
    n = length(b);
    no = [maxx, maxx, maxx, maxx, maxx, maxx];

    % Matrix splitting
    D = diag(diag(A));
    L = -tril(A,-1);
    U = -triu(A,1);

    %% Iteration matrices
    Mj = D \ (L + U);
    yj = D \ b;

    Mgs = (D - L) \ U;
    ygs = (D - L) \ b;


    %% Spectral radii
    rho_vals = [max(abs(eig(Mj))), ...
                max(abs(eig(Mgs)))];

    %% JACOBI
    x = x_0;
    for k = 1:maxx
        x_new = Mj*x + yj;
        if norm(b - A*x_new,2)/norm(b,2) < tol
            break;
        end
        x = x_new;
    end
    no(1) = k;

    %% GAUSS-SEIDEL
    x = x_0;
    for k = 1:maxx
        x = Mgs*x + ygs;
        if norm(b - A*x,2)/norm(b,2) < tol
            break;
        end
    end
    no(2) = k;

    %% SOR
    rlxn_arr(4) = 2/(1 + sqrt(1 - max(abs(eig(Mj)))^2));
    for t = 1:4
        rlxn = rlxn_arr(t);
        Msor = (D - rlxn*L) \ ((1-rlxn)*D + rlxn*U);
        ysor = rlxn * ((D - rlxn*L) \ b);
        x = x_0;
        for k = 1:maxx
            x = Msor*x + ysor;
            if norm(b - A*x,2)/norm(b,2) < tol
                break;
            end
        end
        no(2+t) = k;
        rho_vals = [rho_vals, max(abs(eig(Msor)))];
    end
end