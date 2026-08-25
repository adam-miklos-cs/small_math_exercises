function [rho,err] = lu_alg(A,N)
[m, n] = size(A);
if m ~= n
    error('A is not square.');
end

tol = 1e-6;
if norm(A - A') >= tol
    error('A is non-symmetric.');
end

rho = zeros(N, 1);
err = zeros(N, 1);

A_k = A;

for k = 1:N
    [L, U] = lu(A_k);
    A_k = U*L;
    dA = diag(A_k);
    [~, ind] = max(abs(dA));
    rho(k) = dA(ind);
    err(k) = sum(abs(A_k(ind, :))) - abs(A_k(ind, ind));
end

figure(2);
hold on;

plot(rho, 'b.');
plot(rho-err, 'r.');
plot(rho+err, 'r.');
title('Gergorin-tétel alkalmazása az LU algoritmusra.');
hold off;
end

%[appendix]{"version":"1.0"}
%---
