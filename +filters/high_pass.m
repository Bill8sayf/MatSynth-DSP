function filtred = high_pass(Track, ctx, fc)

if nargin < 3
    fc = 1000;
end

if fc <= 0 || fc == ctx.Fs/2
    error("fc должена быть в диапазоне: (0 ; Fs/2)");
end

K = tan(pi * fc / ctx.Fs);
norm = 1 / (1 + K);

B = [norm, -norm];
A = [1, (K - 1) * norm];

filtred = filter(B, A, Track);
end % конец основной функции