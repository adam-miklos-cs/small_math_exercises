function [rho,err] = qrmax(A,N)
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
    [Q, R] = qr(A_k);
    A_k = R*Q;
    dA = diag(A_k);
    [~, ind] = max(abs(dA));
    rho(k) = dA(ind);
    err(k) = sum(abs(A_k(ind, :))) - abs(A_k(ind, ind));
end

figure(1);
hold on;

plot(rho, 'b.');
plot(rho-err, 'r.');
plot(rho+err, 'r.');
title('Gergorin-tétel alkalmazása a QR algoritmusra.');
hold off;
end

%[appendix]{"version":"1.0"}
%---
