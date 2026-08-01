function [wave] = triangle_tone_generator(A, f, duration, Fs)
% Генерирует тон треугольника по входным параметрам A - амплитуда,
% f - частота повторения в Гц, duration - продолжительность в с, 
% Fs - частота сэмплировния.

if f <= 0
    error("f =< 0 не подходит для triangle_tone_generator");
end
if duration <= 0
    error("duration =< 0 не подходит для triangle_tone_generator");
end
if Fs <= 0
    error("Fs =< 0 не подходит для triangle_tone_generator");
end

Nsamps = round(duration * Fs); % количество отсчётов
s = (0 : Nsamps - 1).';
phase = mod((s / Fs) * f, 1);

wave = A * (2 * abs(2 * phase - 1) - 1);

fprintf('истинная длительность сгененерированная triangle_tone_generator = %g \n', length(wave) / Fs);
end % конец основной функции