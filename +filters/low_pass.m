function filtred = low_pass(fc, ctx, track)
% производит фильтрацию входящей последовательности по требуемому
% fc - частоте среза

if fc <= 0 || fc == ctx.Fs/2
    error("fc должена быть в диапазоне: (0 ; Fs/2)");
end

K = tan(pi * fc / ctx.Fs);
norm = 1 / (1 + K);

% прямая связь
B = [K * norm, K * norm];

% обратная связь
A = [1, (K - 1) * norm];

filtred = filter(B, A, track);
end