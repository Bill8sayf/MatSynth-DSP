function [wave] = sine_tone_generator(A, f, ctx)
% Генерирует тон синусоидальной волны по входным параметрам A - амплитуда,
% f - частота повторения в Гц, duration - продолжительность в с, 
% Fs - частота сэмплировния.

if f <= 0
    error("f =< 0 не подходит для sine_tone_generator");
end

phase = mod((ctx.s / ctx.Fs) * f, 1);

wave = A * sin(2*pi*phase);

% fprintf('истинная длительность сгененерированная sine_tone_generator = %g \n', length(wave) / Fs);
end % конец основной функции