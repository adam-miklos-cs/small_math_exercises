% =========================================================================
% FUNDAMENTALS OF ITERATIVE METHODS
% Demonstrating Bisection, Newton, Secant, Jacobi, and Gauss-Seidel
% =========================================================================

clear; clc; close all;

fprintf('======================================================\n');
fprintf(' PART 1: 1D NON-LINEAR EQUATIONS (The Error Destroyers)\n');
fprintf(' Target: Finding the root of f(x) = x^2 - 3\n');
fprintf('======================================================\n\n');

% The Blackbox representations
f  = @(x) x.^2 - 3;       % The function
df = @(x) 2.*x;           % The exact derivative (Scale factor for Newton)
true_root = sqrt(3);      % The exact mathematical fixed point
tol = 1e-6;

%% --- Method A: The Bisection Method (Linear Convergence, p=1) ---
fprintf('--- Method A: Bisection Method (The Reliable Tortoise) ---\n');
a = 1; b = 2;             % Initial bracket
iter_bisect = 0;

if f(a)*f(b) > 0
    error('Bolzano theorem fails: No sign change!');
end

while (b - a)/2 > tol
    iter_bisect = iter_bisect + 1;
    m = a + (b - a) / 2;
    
    if f(a)*f(m) < 0
        b = m;
    else
        a = m;
    end
    
    % Track the error
    err = abs(m - true_root);
    fprintf(' Iteration %2d | Error: %.8f (Halving)\n', iter_bisect, err);
end
fprintf(' -> Bisection finished in %d iterations.\n\n', iter_bisect);


%% --- Method B: Newton-Raphson (Quadratic Convergence, p=2) ---
fprintf('--- Method B: Newton Method (The Quadratic Hare) ---\n');
x_k = 2.0;                % Initial guess x_0
iter_newton = 0;
err = abs(x_k - true_root);

while err > tol
    iter_newton = iter_newton + 1;
    
    % The Newton Blackbox: x_{k+1} = x_k - f(x_k)/f'(x_k)
    x_k = x_k - f(x_k)/df(x_k); 
    
    % Track the error
    err = abs(x_k - true_root);
    fprintf(' Iteration %2d | Error: %.8f (Squaring!)\n', iter_newton, err);
end
fprintf(' -> Newton finished in %d iterations. Notice the explosive speed!\n\n', iter_newton);


%% --- Method C: The Secant Method (Superlinear Convergence, p=1.618) ---
fprintf('--- Method C: Secant Method (The Derivative-Free Compromise) ---\n');
% Secant needs TWO initial guesses to draw the first secant line
x_prev = 1.0; % x_{k-1}
x_curr = 2.0; % x_k
iter_secant = 0;
err = abs(x_curr - true_root);

while err > tol
    iter_secant = iter_secant + 1;
    
    % The Secant Blackbox: Approximate the derivative using the last two points
    df_approx = (f(x_curr) - f(x_prev)) / (x_curr - x_prev);
    
    % Apply the Newton-like step
    x_next = x_curr - f(x_curr) / df_approx; 
    
    % Shift the memory for the next iteration
    x_prev = x_curr;
    x_curr = x_next;
    
    % Track the error
    err = abs(x_curr - true_root);
    fprintf(' Iteration %2d | Error: %.8f (Superlinear p~1.618)\n', iter_secant, err);
end
fprintf(' -> Secant finished in %d iterations. Fast, and no analytic derivative needed!\n\n', iter_secant);


fprintf('\n======================================================\n');
fprintf(' PART 2: LINEAR SYSTEMS (The Power Method on Error)\n');
fprintf(' Target: Solving Ax = b via Matrix Splitting (A = P - Q)\n');
fprintf('======================================================\n\n');

% Define a strictly diagonally dominant matrix (Guarantees Contraction)
A = [4, 1, 1; 
     1, 5, 2; 
     1, 1, 6];
b = [6; 8; 8];

% Exact solution
x_star = A \ b; 

%% --- 2A: JACOBI ITERATION ---
fprintf('--- Method: JACOBI ITERATION (P = Diagonal) ---\n');
% Matrix Splitting: A = D + (L + U)
D = diag(diag(A));
L_plus_U = A - D;

% The Transition Matrix B = P^{-1}Q  => For Jacobi: B = -D^{-1}(L+U)
B_jacobi = -inv(D) * L_plus_U;
c_jacobi = inv(D) * b;

% Calculate Spectral Radius
rho_jacobi = max(abs(eig(B_jacobi)));
fprintf('Spectral Radius rho(B_jacobi) = %.4f\n', rho_jacobi);

x_k = [0; 0; 0];
for k = 1:8
    x_next = B_jacobi * x_k + c_jacobi;
    err_norm = norm(x_next - x_star);
    fprintf(' Iteration %2d | Error Norm: %.6f\n', k, err_norm);
    x_k = x_next;
end
fprintf('\n');


%% --- 2B: GAUSS-SEIDEL ITERATION ---
fprintf('--- Method: GAUSS-SEIDEL ITERATION (P = Lower Triangle) ---\n');
% Matrix Splitting: A = (L + D) + U
% We pack more information into the "easy" matrix P.
L_plus_D = tril(A);   % Lower triangle including diagonal
U_matrix = triu(A, 1); % Strict upper triangle

% The Transition Matrix B = P^{-1}Q  => For GS: B = -(L+D)^{-1} * U
B_gs = -inv(L_plus_D) * U_matrix;
c_gs = inv(L_plus_D) * b;

% Calculate Spectral Radius
rho_gs = max(abs(eig(B_gs)));
fprintf('Spectral Radius rho(B_gs) = %.4f (Notice it is much smaller than Jacobi!)\n', rho_gs);

x_k_gs = [0; 0; 0];
for k = 1:8
    x_next_gs = B_gs * x_k_gs + c_gs;
    err_norm_gs = norm(x_next_gs - x_star);
    fprintf(' Iteration %2d | Error Norm: %.6f\n', k, err_norm_gs);
    x_k_gs = x_next_gs;
end

fprintf('\nShowcase complete. The error vanishes exponentially as predicted.\n');