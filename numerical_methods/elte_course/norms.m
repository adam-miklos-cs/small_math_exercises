% ============================================================
% NORMS, SVD, & CONVERGENCE
% ============================================================

%% 1. VECTOR NORMS & EQUIVALENCE
% Demonstrating different vector norms and their equivalence in R^n.
fprintf('--- 1. VECTOR NORMS ---\n');
x = [3; -4; 12]; % A simple 3D vector

n1   = norm(x, 1);   % Sum of absolute values
n2   = norm(x, 2);   % Euclidean length
ninf = norm(x, inf); % Maximum absolute value

fprintf('Vector x = [%d; %d; %d]\n', x(1), x(2), x(3));
fprintf('1-norm (Manhattan): %g\n', n1);
fprintf('2-norm (Euclidean): %g\n', n2);
fprintf('Inf-norm (Maximum): %g\n\n', ninf);

%% 2. MATRIX NORMS & SUBMULTIPLICATIVITY
% Showing that ||A*B|| <= ||A|| * ||B|| for induced matrix norms.
fprintf('--- 2. MATRIX SUBMULTIPLICATIVITY ---\n');
A = [1 2; 0 3];
B = [-1 0; 2 1];

norm_AB = norm(A * B, 2);
norm_A_times_norm_B = norm(A, 2) * norm(B, 2);

fprintf('Matrix A:\n'); disp(A);
fprintf('Matrix B:\n'); disp(B);
fprintf('||A * B||_2        = %g\n', norm_AB);
fprintf('||A||_2 * ||B||_2  = %g\n', norm_A_times_norm_B);
if norm_AB <= norm_A_times_norm_B
    fprintf('Result: Submultiplicativity holds! (||AB|| <= ||A||*||B||)\n\n');
end

%% 3. ITERATIVE CONVERGENCE & SPECTRAL RADIUS
% Demonstrating that if spectral radius rho(T) < 1, then T^k -> 0.
fprintf('--- 3. SPECTRAL RADIUS & CONVERGENCE ---\n');
T = [0.5 0.4; 0.2 0.6]; % Iteration matrix

% Calculate eigenvalues and spectral radius
eigenvalues = eig(T);
rho = max(abs(eigenvalues));

fprintf('Iteration Matrix T:\n'); disp(T);
fprintf('Eigenvalues of T: %g, %g\n', eigenvalues(1), eigenvalues(2));
fprintf('Spectral Radius rho(T): %g\n', rho);

if rho < 1
    fprintf('Since rho(T) < 1, T^k will converge to the zero matrix.\n');
    % Demonstrate convergence over 20 iterations
    T_k = T;
    for k = 2:20
        T_k = T_k * T;
    end
    fprintf('T^20 (after 20 iterations):\n');
    disp(T_k);
else
    fprintf('Since rho(T) >= 1, the iteration will NOT converge.\n');
end

%% 4. SVD AND MATRIX NORMS
% Connecting the geometry of SVD to the 2-norm and Frobenius norm.
fprintf('--- 4. SVD & MATRIX NORMS ---\n');
M = [3 1; 1 3; 0 2]; % A 3x2 matrix

% Compute Singular Value Decomposition
[U, S, V] = svd(M);

% Extract singular values (diagonal of S)
singular_values = diag(S);
sigma_max = max(singular_values);

% Calculate norms
norm2 = norm(M, 2);
normF = norm(M, 'fro');

% Calculate Frobenius norm manually using singular values
fro_from_svd = sqrt(sum(singular_values.^2));

fprintf('Matrix M:\n'); disp(M);
fprintf('Singular values of M: %g, %g\n', singular_values(1), singular_values(2));
fprintf('Maximum Singular Value (sigma_max): %g\n', sigma_max);
fprintf('MATLAB norm(M, 2)                 : %g\n', norm2);
fprintf('-> Notice: ||M||_2 is exactly the maximum singular value!\n\n');

fprintf('MATLAB norm(M, ''fro'')            : %g\n', normF);
fprintf('sqrt(sum(sigma_i^2))              : %g\n', fro_from_svd);
fprintf('-> Notice: Frobenius norm is the Euclidean norm of singular values!\n');

% ============================================================
% END OF SHOWCASE
% ============================================================