% =========================================================================
% The Anatomy of Errors
% ========================================================================

% Set the command window output to display more decimal places
format long; 

%% Part 1: Machine Epsilon (The Discrete World)
% Calculating the machine epsilon, which is the smallest positive number 
% in floating-point arithmetic such that 1 + eps > 1.

disp('--- Part 1: Machine Epsilon ---');

e = 1;
while 1 + e > 1
    e = e / 2;
end

% Multiply by 2 to step back to the last value that satisfied the condition
e = e * 2; 

disp(['Calculated eps: ', num2str(e)]);
disp(['Built-in eps:   ', num2str(eps)]);
disp(['Difference:     ', num2str(norm(e - eps))]);
disp(' ');

%% Part 2: Measuring Errors (Absolute vs. Relative)
% Demonstrating why relative error is a more meaningful metric 
% than absolute error across different scales.

disp('--- Part 2: Measuring Errors ---');

% Example scales: a microchip (0.001), a table (1), and a bridge (1000)
x_precise = [0.001, 1, 1000]; 

% Assuming a constant measurement error of 0.1 for all items
x_measured = x_precise + 0.1;

% Element-wise calculation of errors
abs_error = abs(x_measured - x_precise);
rel_error = abs_error ./ abs(x_precise);

disp(['Absolute errors: ', num2str(abs_error)]);
% Relative error shows the true impact: 10000% vs 10% vs 0.01%
disp(['Relative errors: ', num2str(rel_error)]); 
disp(' ');

%% Part 3: Error Propagation and Catastrophic Cancellation
% Demonstrating the loss of significance when subtracting two closely 
% related numbers using the quadratic formula: ax^2 + bx + c = 0

disp('--- Part 3: Catastrophic Cancellation ---');

% 1. Setting parameters (Extreme case where b >> a, c)
a = 1;
b = 1e8; % Extremely large 'b' value (100 million)
c = 1;

% 2. Naive Formula (High risk of catastrophic cancellation)
% Formula: x1 = (-b + sqrt(b^2 - 4ac)) / (2a)
x1_naive = (-b + sqrt(b^2 - 4*a*c)) / (2*a);

% 3. Stable Formula (Algebraically rewritten)
% Derived by multiplying the numerator and denominator by the conjugate:
% Formula: x1 = (2c) / (-b - sqrt(b^2 - 4ac))
x1_stable = (2*c) / (-b - sqrt(b^2 - 4*a*c));

% 4. Displaying results using scientific notation
fprintf('Naive result (destroyed by rounding error): %e\n', x1_naive);
fprintf('Stable result (the true mathematical root): %e\n', x1_stable);
disp(' ');

%% Part 4: Algorithmic Stability and Taylor Series Approximation
% Evaluating the function f(x) = (e^x - 1) / x near zero.
% Demonstrating how a mathematically well-conditioned problem 
% requires a stable algorithm to avoid division by near-zero values.

disp('--- Part 4: Algorithmic Stability ---');

% Extremely small input value
x = 1e-16; 

% 1. Naive implementation
f_naive = (exp(x) - 1) / x;
disp(['Naive evaluation result: ', num2str(f_naive)]);

% 2. Stable implementation using 2nd-order Taylor expansion (Maclaurin series)
% exp(x) ≈ 1 + x + x^2/2  -->  f(x) ≈ (1 + x + x^2/2 - 1) / x  -->  f(x) ≈ 1 + x/2
f_stable = 1 + x / 2;
disp(['Stable evaluation result: ', num2str(f_stable)]);
disp(' ');

%% End of Script