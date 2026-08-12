function [wave] = mean_tone_generator(A, f, ctx)
% Генерирует тон мендра по входным параметрам A - амплитуда,
% f - частота повторения в Гц, duration - продолжительность в с, 
% Fs - частота сэмплировния.

if f <= 0
    error("f =< 0 не подходит для mean_tone_generator");
end

phase = mod((ctx.s / ctx.Fs) * f, 1);

wave = A * (2 * (phase < 0.5) - 1);

% fprintf('истинная длительность сгененерированная mean_tone_generator = %g \n', length(wave) / Fs);
end % конец основной функции