function filtred = low_pass_2nd(ctx, track, fc, Q)
% Q - добротность

if nargin < 4
    Q = 0.707;
end

if nargin < 3
    fc = 1000;
end

if Q <= 0
    error("Q должно быть больше 0")
end

if fc <= 0 || fc == ctx.Fs/2
    error("fc должена быть в диапазоне: (0 ; Fs/2)");
end

w0 = 2 * pi * fc / ctx.Fs;
alpha = sin(w0) / (2 * Q);

% Коэффициенты
b0 =  (1 - cos(w0)) / 2;
b1 =   1 - cos(w0);
b2 =  (1 - cos(w0)) / 2;
a0 =   1 + alpha;
a1 =  -2 * cos(w0);
a2 =   1 - alpha;

% Нормировка (чтобы a0 всегда было 1)
B = [b0, b1, b2] / a0;
A = [1, a1/a0, a2/a0];

filtred = filter(B, A, track);
end