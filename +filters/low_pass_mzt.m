function filtred = low_pass_mzt(Track, ctx, fc)

wc = 2*pi * fc;
Ts = 1 / ctx.Fs;

p = exp(-wc * Ts);

B = [1 - p];
A = [1, -p];

filtred = filter(B, A, Track);

end % конец основной функции