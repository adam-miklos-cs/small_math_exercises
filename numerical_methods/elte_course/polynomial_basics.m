%% POLYNOMIAL ROOTS AND THE HORNER ALGORITHM
% Clear workspace and command window
clear; clc; close all;

%% Phase 1: Polynomial Anatomy and Exact Roots
fprintf('--- Phase 1: Analyzing the Polynomial ---\n');

% INPUT: Polynomial coefficients (descending order)
% P(x) = 2x^4 - 3x^3 + 0x^2 + 5x - 7
p = [2, -3, 0, 5, -7]; 

% BLACK BOX: Finding exact roots
r_exact = roots(p);
disp('Exact roots found:');
disp(r_exact);

% Visualizing the polynomial
x = linspace(-2, 2.5, 1000);
y = polyval(p, x); 

figure(1);
plot(x, y, 'LineWidth', 2);
grid on;
title('P(x) = 2x^4 - 3x^3 + 5x - 7');
xlabel('x');
ylabel('P(x)');

%% Phase 2: The "Root Quarantine" (Estimating Bounds)
fprintf('\n--- Phase 2: Root Quarantine ---\n');

% Safety check: Leading coefficient and constant must not be zero
if p(1) == 0 || p(end) == 0
    error('Leading coefficient and constant term must be non-zero.');
end

% BLACK BOX: Calculating the bounds
% For R: divide the max of all OTHER coefficients by the leading coeff p(1)
max_other_R = max(abs(p(2:end)));
R = 1 + max_other_R / abs(p(1));

% For r: divide the max of all OTHER coefficients by the constant p(end)
max_other_r = max(abs(p(1:end-1)));
r = 1 / (1 + max_other_r / abs(p(end)));

fprintf('Calculated Inner Bound (r): %.4f\n', r);
fprintf('Calculated Outer Bound (R): %.4f\n', R);

% OUTPUT & VISUALIZATION: Plotting the Quarantine Zone on the Complex Plane
figure(2);
t = linspace(0, 2*pi, 1000);

% Outer circle coordinates
x_R = R * cos(t);
y_R = R * sin(t);

% Inner circle coordinates
x_r = r * cos(t);
y_r = r * sin(t);

% Plotting
plot(x_R, y_R, 'b-', 'LineWidth', 1.5); hold on;
plot(x_r, y_r, 'b-', 'LineWidth', 1.5);
% Plotting the exact roots from Phase 1
plot(real(r_exact), imag(r_exact), 'rx', 'MarkerSize', 10, 'LineWidth', 2);

axis equal; grid on;
title('Root Quarantine on the Complex Plane');
xlabel('Real Part');
ylabel('Imaginary Part');
legend('Outer Bound (R)', 'Inner Bound (r)', 'Exact Roots');
hold off;

%% Phase 3: Horner''s Engine and Basis Transformation (Taylor)
fprintf('\n--- Phase 3: Horner''s Method & Taylor Series ---\n');

% INPUT: A new test polynomial and an anchor point
p_test = [1, -1, 1, -1]; % P(x) = x^3 - x^2 + x - 1
xi = 1;

% Executing the Matryoshka Loop
p_current = p_test;
degree = length(p_test) - 1;
taylor_coeffs = zeros(1, degree + 1);

fprintf('Generating Taylor coefficients around xi = %d\n', xi);
fprintf('-------------------------------------------\n');

for i = 1:(degree + 1)
    % Call the custom Horner function (defined at the end of the script)
    [rem, q_new] = my_horner(p_current, xi);
    taylor_coeffs(i) = rem; % Store the remainder
    p_current = q_new;      % The quotient becomes the input for the next round
    
    fprintf('Remainder %d (c_%d): %d\n', i, i-1, rem);
end

fprintf('\nTaylor Coefficients array [c_0, c_1, c_2, ...]:\n');
disp(taylor_coeffs);


%% --- LOCAL FUNCTIONS ---

function [remainder, q] = my_horner(poly_coeffs, x_val)
    % my_horner evaluates a polynomial using Horner's method.
    % It returns the remainder (P(x_val)) and the coefficients of the quotient polynomial.
    
    n = length(poly_coeffs);
    q = zeros(1, n-1); % The quotient polynomial will be one degree lower
    q(1) = poly_coeffs(1);
    
    for k = 2:n-1
        q(k) = poly_coeffs(k) + x_val * q(k-1);
    end
    
    remainder = poly_coeffs(end) + x_val * q(end);
end