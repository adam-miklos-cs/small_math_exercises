% =========================================================================
% SENSITIVITY AND STABILITY OF LINEAR EQUATION SYSTEMS
% =========================================================================

%% PHASE 1: System Initialization (The Black Boxes)
% We define two systems: a well-behaved random matrix and an extremely 
% sensitive (ill-conditioned) Hilbert matrix.

n = 10;

A_well = randn(n); % Well-conditioned system
A_ill  = hilb(n);  % Ill-conditioned system (Hilbert matrix)

% Calculate norms
norm_A_well = norm(A_well);
norm_A_ill  = norm(A_ill);

% Calculate condition numbers (The Error Amplification Factor)
cond_A_well = cond(A_well);
cond_A_ill  = cond(A_ill);

%{
  INTUITION: 
  Based on the magnitude of cond(A_ill) being around 1e13, we expect to lose 
  approximately ~13 decimal places of precision due to the system's inherent 
  sensitivity to noise.
%}

fprintf('--- Phase 1: Matrix Properties ---\n');
fprintf('Well-Conditioned (Random) - Cond: %.2e\n', cond_A_well);
fprintf('Ill-Conditioned (Hilbert) - Cond: %.2e\n\n', cond_A_ill);

%% PHASE 2: Forward Error (Amplification of Input Noise)
% We simulate a perfect scenario, then introduce a microscopic measurement 
% noise to the right-hand side vector (input) to observe the output distortion.

x_exact = ones(n, 1);

% Theoretical perfect inputs (Right-Hand Side)
b_well = A_well * x_exact;
b_ill  = A_ill * x_exact;

% Adding microscopic measurement noise (Delta b)
delta_b = randn(n, 1) * 1e-6;
b_well_noisy = b_well + delta_b;
b_ill_noisy  = b_ill  + delta_b;

% Solving the perturbed systems (The computer's approximation)
x_approx_well = A_well \ b_well_noisy;
x_approx_ill  = A_ill  \ b_ill_noisy;

% Calculating relative errors
rel_err_input_well = norm(delta_b) / norm(b_well);
rel_err_input_ill  = norm(delta_b) / norm(b_ill);

rel_err_output_well = norm(x_exact - x_approx_well) / norm(x_exact);
rel_err_output_ill  = norm(x_exact - x_approx_ill)  / norm(x_exact);

fprintf('--- Phase 2: Forward Error ---\n');
fprintf('Well-Conditioned -> Input Err: %.2e | Output Err: %.2e\n', rel_err_input_well, rel_err_output_well);
fprintf('Ill-Conditioned  -> Input Err: %.2e | Output Err: %.2e\n\n', rel_err_input_ill, rel_err_output_ill);

%% PHASE 3: Backward Stability (Validating the Algorithm)
% Was the computer algorithm bad, or was the physical model bad?
% We check the relative residual (eta) to prove the algorithm's innocence.

% Residuals for the perturbed problem: r = b_noisy - A * x_approx
r_well = b_well_noisy - A_well * x_approx_well;
r_ill  = b_ill_noisy  - A_ill  * x_approx_ill;

% Relative residuals (eta)
eta_well = norm(r_well) / (norm(A_well) * norm(x_approx_well));
eta_ill  = norm(r_ill)  / (norm(A_ill)  * norm(x_approx_ill));

fprintf('--- Phase 3: Backward Stability (eta) ---\n');
fprintf('Well-Conditioned Relative Residual (eta): %.2e\n', eta_well);
fprintf('Ill-Conditioned  Relative Residual (eta): %.2e\n\n', eta_ill);
fprintf('CONCLUSION:\n');
fprintf('Both eta values are very small.\n');
fprintf('This proves the MATLAB solver is backward stable. The massive error\n');
fprintf('in the Hilbert system is purely a consequence of the problem''s condition number.\n\n');

%% PHASE 4: Visualization
% Plotting the results to visually demonstrate the sensitivity.

figure('Name', 'System Sensitivity Demonstration', 'Position', [100, 100, 800, 500]);
hold on; grid on;

plot(1:n, x_exact, 'g-o', 'LineWidth', 2, 'MarkerSize', 8, 'DisplayName', 'Exact Solution (x_{exact})');
plot(1:n, x_approx_well, 'c-*', 'LineWidth', 1.5, 'MarkerSize', 8, 'DisplayName', 'Well-Cond. Approx');
plot(1:n, x_approx_ill, 'r-x', 'LineWidth', 1.5, 'MarkerSize', 8, 'DisplayName', 'Ill-Cond. Approx (Hilbert)');

title('Impact of 1e-6 Input Noise on the Computed Solution');
xlabel('Vector Element Index');
ylabel('Computed Solution Value');
legend('Location', 'best', 'FontSize', 11);
hold off;