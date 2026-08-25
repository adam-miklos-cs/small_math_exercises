A = [
        0 0 0 1 0 0 0;
        1 1 1 1 0 0 0;
        8 4 2 1 1 0 0;
        27 9 3 1 8 1 0;
        64 16 4 1 27 8 1;
        0 0 1 0 0 0 0;
        48 8 1 0 27 12 3;
    ];
b = [1; 0; 5; 8; 17; 0; 8;];
c = A \ b

x = linspace(0, 4, 101);

s_base = polyval(c(1:4), x);
ds_base = polyval((3:-1:1).*c(1:3)', x);

t1 = max(x-1, 0);
t2 = max(x-2, 0);
t3 = max(x-3, 0);

s = s_base + c(5)*t1.^3 + c(6)*t2.^3 + c(7)*t3.^3;
ds = ds_base + 3*c(5)*t1.^2 + 3*c(6)*t2.^2 + 3*c(7)*t3.^2;

p = polyfit((0:4), [1 0 5 8 17], 4);
dp = p(1:4).*(4:-1:1);

f = @(x) cos(pi*x) + x.^2;
df = @(x) -sin(pi*x)*pi + 2*x;

yf = f(x);
ydf = df(x);

yp = polyval(p, x);
ydp = polyval(dp, x);

subplot(2, 2, 1)
title("Interpolation using polyfit")
hold on
plot((0:4), f(0:4), "*", x, yf, "r", x, yp, "g")
legend("Interpolation points", "f", "Interpolating polynomial")
hold off

subplot(2, 2, 2)
title("Derivative of the interpolating polynomial using polyfit")
hold on
plot([0, 4], df([0, 4]), "*", x, ydf, "r", x, ydp, "g")
legend("Additional condition points", "Derivative of f", "Derivative of the interpolating polynomial")
hold off

subplot(2, 2, 3)
hold on
title("Interpolation using splines")
plot((0:4), f(0:4), "*", x, yf, "r", x, s, "g")
legend("Interpolation points", "f", "Interpolating spline")
hold off

subplot(2, 2, 4)
title("Derivative of the interpolating polynomial using splines")
hold on
plot([0, 4], df([0, 4]), "*", x, ydf, "r", x, ds, "g")
legend("Additional condition points", "Derivative of f", "Derivative of the interpolating spline")
hold off

e_fp = norm(yf - yp, "inf");
e_dfdp = norm(ydf - ydp, "inf");
e_fs = norm(yf - s, "inf");
e_dfds = norm(ydf - ds, "inf");

disp(["Error of the polyfit interpolation", e_fp])
disp(["Error of the derivative of polyfit interpolation", e_dfdp])
disp(["Error of the spline interpolation", e_fs])
disp(["Error of the derivative of spline interpolation", e_dfds])

