% =========================================================================
% Matrix Decompositions, Stability, and Algorithmic Efficiency
% =========================================================================

%% TASK 1: The "Overprotective Mother" and Brute Force (Backslash vs LU vs Cholesky)
disp('--- TASK 1: Performance of LU vs Cholesky vs Backslash ---');

n = 3000; 
% Create a guaranteed Symmetric Positive Definite (SPD) matrix
A = randn(n); 
A = A'*A + 10*eye(n); 
b = randn(n, 1);

% Method A: MATLAB's built-in magic (Polyalgorithm)
tic;
x1 = A \ b;
time_backslash = toc;
fprintf('Backslash (\\) time: %.4f seconds\n', time_backslash);

% Method B: Forced General LU Decomposition
tic;
[L, U] = lu(A);
x2 = U \ (L \ b);
time_lu = toc;
fprintf('General LU time: %.4f seconds\n', time_lu);

% Method C: Forced Cholesky Decomposition
tic;
R = chol(A);
x3 = R \ (R' \ b);
time_chol = toc;
fprintf('Cholesky time: %.4f seconds\n', time_chol);

% QUESTION: Which explicit method (LU or Cholesky) is closer to the Backslash time?
% ANSWER: Cholesky time is almost identical to the Backslash time.
% TAKEAWAY: MATLAB's '\' operator is smart. It checks if 'A' is 
% symmetric. If it is, it attempts Cholesky (which takes roughly 1/3 n^3 ops) 
% instead of LU (2/3 n^3 ops). The slight overhead in '\' is just the time 
% it takes to perform those initial checks.


%% TASK 2: The "Time Travel" Verification (PA = LU)
disp(newline);
disp('--- TASK 2: Partial Pivoting and Time Travel ---');

% A highly sensitive matrix where the first pivot is dangerously close to zero
A = [1e-16, 1; 1, 1];

% We ask MATLAB for the honest, full decomposition including the Permutation matrix (P)
[L, U, P] = lu(A);

% Calculate the error between PA and LU
error_PA_LU = norm(P*A - L*U);
fprintf('Error of (P*A - L*U): %e\n', error_PA_LU);

% QUESTION: If we calculated norm(A - L*U), would it be zero? Why do we need P?
% ANSWER: No, norm(A - L*U) would NOT be zero. The rows of L*U are swapped.
% TAKEAWAY: To avoid "catastrophic cancellation" and dividing by near-zero 
% (1e-16), MATLAB swapped the rows during elimination. The 'P' matrix allows 
% us to pretend that we swapped the rows at the very beginning of time. 
% P*A = L*U shows that this mathematical "time travel" works perfectly.


%% TASK 3: The Mirror Room (QR Decomposition and Householder Stability)
disp(newline);
disp('--- TASK 3: QR Decomposition and Algorithmic Best Practices ---');

A = magic(5); 
b = ones(5, 1);

% Perform QR Decomposition (Using Householder Reflections under the hood)
[Q, R] = qr(A);

% Verify the orthogonality of Q
E = Q' * Q; 
orthogonality_error = norm(E - eye(5));
fprintf('Orthogonality error of Q (norm(Q''*Q - I)): %e\n', orthogonality_error);

% Solve the system: Ax = b --> QRx = b --> Rx = Q'b
% Note: We DO NOT use x = Q \ (R \ b)
x = R \ (Q' * b);
disp('Solution x:');
disp(x);

% QUESTION: Why do we use 'R \ (Q'' * b)' instead of 'Q \ (R \ b)'?
% ANSWER: Q \ ... treats Q as a general matrix and might trigger an O(n^3) 
% LU solve. However, since Q is orthogonal, its inverse is its transpose (Q').
% Multiplying Q' * b is a simple O(n^2) matrix-vector multiplication.
% TAKEAWAY: Householder reflections guarantee that Q is perfectly orthogonal 
% (unlike the unstable Classical Gram-Schmidt). Because Q is orthogonal, 
% we can invert it instantly for free by transposing it, reducing the solve 
% time to O(n^2).