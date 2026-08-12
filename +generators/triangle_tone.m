function [wave] = triangle_tone_generator(A, f, ctx)
% Генерирует тон треугольника по входным параметрам A - амплитуда,
% f - частота повторения в Гц, duration - продолжительность в с, 
% Fs - частота сэмплировния.

if f <= 0
    error("f =< 0 не подходит для triangle_tone_generator");
end

phase = mod((ctx.s / ctx.Fs) * f, 1);

wave = A * (2 * abs(2 * phase - 1) - 1);

% fprintf('истинная длительность сгененерированная triangle_tone_generator = %g \n', length(wave) / Fs);
end % конец основной функции