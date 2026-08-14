function filtred = biquad_bpf(track, ctx, fc, Q)
% Полосовой фильтр 2-го порядка (RBJ)
% Пропускает только узкую полосу частот вокруг fc

if fc <= 0 || fc >= (ctx.Fs / 2)
    error("Частота среза fc должна быть в диапазоне (0, Fs/2)");
end
if nargin < 4
    Q = 1.0;
end

w0 = 2 * pi * fc / ctx.Fs;
alpha = sin(w0) / (2 * Q);

b0 =   alpha;
b1 =   0;
b2 =  -alpha;
a0 =   1 + alpha;
a1 =  -2 * cos(w0);
a2 =   1 - alpha;

B = [b0, b1, b2] / a0;
A = [1, a1 / a0, a2 / a0];

filtred = filter(B, A, track);
end